From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] networkmanager-sstp: vendor CVE-2026-91838 patch
Date: Mon, 16 Nov 2026 22:44:05 +0000
Message-ID: <589214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589214
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR follows up on #575922 at SuperSandro2000's request, applying the GNOME patch (!60) directly in the repository, unchanged and keeping the original authorship (Vitaly Lipatov). Since the upstream merge has not been accepted yet and the commits may disappear from GitLab (jtojnar's warning), the local copy ensures the stability of the fix. `nix-build -A networkmanager-sstp` passes on x86_64-linux, and the code was prepared with AI assistance (recorded in the commit's `Assisted-by`).

(Machine-translated from Portuguese.)

Original (Portuguese)
O PR dá seguimento ao #575922 a pedido do SuperSandro2000, aplicando o patch do GNOME (!60) diretamente no repositório, sem alterações e mantendo a autoria original (Vitaly Lipatov). Como o merge upstream ainda não foi aceite e os commits podem desaparecer do GitLab (aviso do jtojnar), a cópia local garante a estabilidade do fix. `nix-build -A networkmanager-sstp` passa em x86_64-linux, e o código foi preparado com auxílio de IA (registado no `Assisted-by` do commit).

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
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589214
base-commit: 7630aad1b5326ec6446b9e6eb4fc02f363531aa9
