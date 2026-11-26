From: "DarkGuibrine" <DarkGuibrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] keyguard: add darkguibrine as maintainer
Date: Thu, 26 Nov 2026 23:10:12 +0000
Message-ID: <593898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593898
X-GitHub-Login: DarkGuibrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am adding myself as maintainer because I currently use this package through Flatpak and would like to use it natively on my system. It currently has no maintainer, is outdated and broken, so I am opening this PR to become the maintainer and keep it up to date. The version update and build fixes are in #594072.

I used OpenCode with DeepSeek V4.1 Flash 1017 to assist me. I reviewed and tested the result.

Original wording (Portuguese)
Estou atualizando esse pacote pois uso ele atualmente via flatpak e gostaria de usar nativo no meu sistema. Atualmente ele está sem mantedor, desatualizado e quebrado por isso estou fazendo esse PR para ser o mantedor e manter ele atualizado.

Foi utilizado o Opencode com o DeepSeek v4.1 flash 1017 para me auxiliar. Revisei e testei o resultado.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform: not applicable, this only changes `meta.maintainers`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/593898
base-commit: f576217bfa80e4700fbe01f6648492569292786a
