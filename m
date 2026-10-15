From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] cockpit: 368 -> 369, files 45 -> 46, machines 357 -> 358, podman 131 -> 132
Date: Thu, 15 Oct 2026 17:37:53 +0000
Message-ID: <574534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574534
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the Cockpit release from 2026-10-07.

- cockpit: 368 -> 369. Upstream notes: translations and dependency updates. https://github.com/cockpit-project/cockpit/releases/tag/369
- cockpit-files: 45 -> 46. Same class of update. https://github.com/cockpit-project/cockpit-files/releases/tag/46
- cockpit-machines: 357 -> 358. Drops the qemu-char-spice recommendation after Fedora 45, updates a RHEL docs link, plus translations. https://github.com/cockpit-project/cockpit-machines/releases/tag/358
- cockpit-podman: 131 -> 132. Translations and dependency updates. https://github.com/cockpit-project/cockpit-podman/releases/tag/132

The plugins copy `pkg/lib` out of `cockpit.src`, so they are built against 369 in this PR.

nixkeeper (`checkedAt` 2026-10-15T16:44:45Z) had these four outdated, with no version-bump PR open. The cockpit update bot's last log failed while pushing its branch. The plugin bots reported no change. The CVE entries still shown for cockpit and cockpit-files are already fixed in 360 and 45; the tracker issues are closed.

Built `cockpit`, `cockpit-files`, `cockpit-machines`, and `cockpit-podman` on x86_64-linux. Did not run `nixosTests.cockpit`.

Assisted-by: Grok Build (Grok 4.7)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574534
base-commit: 17cab785861231c55edc93da70f9f011a84a3d60
