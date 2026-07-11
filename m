From: "brw" <brw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vivaldi-ffmpeg-codecs: update from vivaldi 8.1.4087.48 update-ffmpeg
Date: Sat, 11 Jul 2026 17:06:37 +0000
Message-ID: <540805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540805
X-GitHub-Login: brw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the snap URLs with the ones from the update-ffmpeg script in the latest Vivaldi release. 8.1.4087.48 won't launch with the old one (`undefined symbol: av_dynamic_hdr_smpte2094_app5_to_t35`).

The version string format has changed as well since the last time the package was updated. Is the new version string fine like this?
```
❯ unsquashfs -l -max 1 XXzVIXswXKHqlUATPqGCj2w2l7BxosS8_117.snap
squashfs-root
squashfs-root/chromium-ffmpeg-120726
squashfs-root/chromium-ffmpeg-121586
squashfs-root/chromium-ffmpeg-122056
squashfs-root/chromium-ffmpeg-123075
squashfs-root/chromium-ffmpeg-git-2026-01-05
squashfs-root/chromium-ffmpeg-git-2026-01-28
squashfs-root/chromium-ffmpeg-git-2026-02-09
squashfs-root/chromium-ffmpeg-git-2026-03-16
squashfs-root/chromium-ffmpeg-git-2026-05-18
squashfs-root/meta
squashfs-root/snap
```
Should be merged after/with #540169

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/540805
base-commit: 2f710f761a236666bcb740287a93427871db7ece
