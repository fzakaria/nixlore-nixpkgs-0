From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_nixtamal:_1.1.1_=E2=86=92_1.1.2?=
Date: Wed, 18 Feb 2026 21:02:12 +0000
Message-ID: <491867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491867
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cmdliner 2.x support
```console
$ nixtamal show
nixpkgs: (archive)
	fetch-time: build
	url: https://github.com/NixOS/nixpkgs/archive/500435a9e724c08bdda83899c522f9160fc1dc4f.tar.gz
	fresh-cmd: $ git ls-remote https://github.com/NixOS/nixpkgs.git --branches staging-next | cut -f1
	fresh-value: 500435a9e724c08bdda83899c522f9160fc1dc4f
	hash-algorithm: SHA-256
	hash-value: sha256-k8b3uNy8qgdgfxfjSW+WT3tDnAbdOL65+Ck3/PWzVgQ=
	frozen: false
$ nix repl --file nix/tamal/default.nix
Nix 2.31.3
Type :? for help.
Loading installable ''...
Added 2 variables.
dash-nix, nixpkgs
nix-repl> pkgs = import nixpkgs { }

nix-repl> :p pkgs.ocamlPackages.cmdliner.version
2.1.0
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

[^1]

[^1]: Please consider [giving up MS GitHub](https://sfconservancy.org/GiveUpGitHub/) or offering a non-proprietary, non-US-corporate-controlled mirror for this free software project. I wish to delete this Microsoft account in the future, but I need more projects like this to support alternative methods to send patches & contribute.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/491867
base-commit: ddf7d799caf0c5dce6ec58571d23342b454a3647
