From: "libewa" <libewa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hamr: init at 1.1
Date: Thu, 27 Aug 2026 12:02:57 +0000
Message-ID: <557028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557028
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[hamr] is a link compressor. This commandline tool allows compressing and decompressing links even without a connection to ha.mr.

Links created by the tool look like this:
- http://ha.mr#[)D;6EK7uK*a.!YR5bbjM9&-
- http://ha.mr#💂🏻🇬🇲👩🏼‍❤️‍💋‍👨🏾🇳🇫👰🏼‍♀️🕵🏽👨🏾‍🫯‍👨🏼♦️🧜🏼🖐🏻📼🫲🏻👨🏽‍❤️‍👨🏿 (using emoji as the encoding)
- HTTP://HA.MR/V:YNOV$WF8K293G-1PHW*WRMPJP7 (optimized for QR code ASCII mode)

[hamr]: https://ha.mr

I accidentally closed the previous PR #552580. The reviewer on that PR was @coolcuber.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/557028
base-commit: a1c7529cd42fdfc3098b2444a0f48ed8e954a689
