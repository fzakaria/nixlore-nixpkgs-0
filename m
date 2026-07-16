From: "ndenissov" <ndenissov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cloudflare-warp: 2026.3.846.0 -> 2026.6.836.0 (Darwin: 2026.6.822.0)
Date: Thu, 16 Jul 2026 12:16:24 +0000
Message-ID: <542553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542553
X-GitHub-Login: ndenissov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `cloudflare-warp` to the latest stable versions. Starting from version `2026.4.*`, the client GUI has been rewritten in Flutter, introducing new library dependencies and requiring changes to path patching and the NixOS module.

#### Summary of changes:
- **Package**: Bumped Linux to `2026.6.836.0` and macOS to `2026.6.822.0`. Added dependencies for the new Flutter GUI and patched absolute paths inside compiled binaries. Adjusted the `updateScript` to only target Linux automatically.
- **NixOS Module**: Registered D-Bus policies and added systemd user services to support the new GUI client.

- Changelog: https://developers.cloudflare.com/changelog/product/cloudflare-one-client/
---

#### Verification & Disclosures:
- **Testing**: Tested on `x86_64-linux` (Wayland and X11). Verification on macOS is welcome.
- **AI Policy**: AI was used to assist in the development of this PR.

---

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

#### Maintainers tagged:

@marcusramberg @anish

@treyfortmuller

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542553
base-commit: 2350bde469c4f37c24ab8cd598f751e653a5f21e
