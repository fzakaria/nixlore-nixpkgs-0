From: "RogueOneEcho" <RogueOneEcho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] caesura: 0.31.0 -> 0.32.0
Date: Sun, 11 Oct 2026 14:03:41 +0000
Message-ID: <572822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572822
X-GitHub-Login: RogueOneEcho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Update caesura to 0.32.0 https://github.com/RogueOneEcho/caesura/releases/tag/v0.32.0

2. Align nix-os with the flake: https://github.com/RogueOneEcho/nix/blob/main/pkgs/caesura.nix

- Remove the patch which was merged upstream https://github.com/RogueOneEcho/caesura/pull/247
- Add install check with `caesura version --offline` https://github.com/RogueOneEcho/caesura/commit/ddc28cad6af4cc37d214740ff0fc6d385aa0f9cd
- Remove `cacert` and `SSL_CERT_FILE` as tests now fully mocks Reqwest clients https://github.com/RogueOneEcho/caesura/issues/249
- Remove unused `CAESURA_NIX` https://github.com/RogueOneEcho/caesura/commit/9267ae1e21b9cf2056ea37280160f94bfa09b16d

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/572822
base-commit: 294934121eeb8fce4095b04df4efbde22f0102af
