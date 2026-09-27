From: "Merikei" <Merikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_chameleonultragui:_1.3_=E2=86=92_1.3-stableish-2026?= =?utf-8?q?-09-23,_add_maintainer?=
Date: Sun, 27 Sep 2026 23:28:53 +0000
Message-ID: <567697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567697
X-GitHub-Login: Merikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/GameTec-live/ChameleonUltraGUI/releases/dev

Thanks @Wilaz for getting v1.3 in to nixpkgs!

Apparently the main branch is considered stableish

> Main is assumed stable ish and everything builds from main and thats it
— GameTec-live https://github.com/GameTec-live/ChameleonUltraGUI/pull/1008#issuecomment-5847621957

so I've updated to that, and called the version such.
While calling it `-unstable-` is [_recommended_](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning), per [RFC2119](https://www.rfc-editor.org/info/rfc2119), it's optional as long as the full implications are known and carefully weighed:
no custom `passthru.updateScript` is in use, and I've added myself as a maintainer to help keep up with future updates :)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - [x] connect over USB
  - [x] read HF tag
  - [x] use file picker (GNOME)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/567697
base-commit: 02151a19ef620eaeb2b3b0f125bc67af70c7eae1
