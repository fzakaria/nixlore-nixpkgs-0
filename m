From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lixPackageSets.stable.nurl: init at 0.4.0
Date: Mon, 09 Feb 2026 03:17:43 +0000
Message-ID: <488574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488574
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also overrides nurl for lixPackageSets.*.nix-init, so it doesn't depend on cpp nix

Before:
```console
$ nix path-info result/ -r | rg -- -nix-
/nix/store/1gv9jskvy4g04p5jpwxrdq2cwcnji39i-nix-main-2.31.3
/nix/store/aps7lmjy30p7x06gm3h2h4hvv04l4qh4-nix-fetchers-2.31.3
/nix/store/acsnl92pb1yhsqciazz6bbkbcyjczn96-nix-expr-2.31.3
/nix/store/4vh92xsxdll0n3iqsjjgs3mrch50ws4n-nix-flake-2.31.3
/nix/store/0fpyygvvmwgdyck7gl2rn30mhd6qpfx2-nix-cmd-2.31.3
/nix/store/y7m2phpvda41km4m4hqg1p08acvqi44r-nix-2.31.3
/nix/store/wxm9qds5wayqnfryk3mgqikg0v4gm98l-nix-2.31.3
/nix/store/wbccs44bvl0sg3bjib0pc9yymqxh080i-nix-init-0.3.3
```
After:
```console
$ nix path-info result/ -r | rg -- -nix-
/nix/store/ml9lpg4xn3kdfw3hlwivpsn4lk7swb20-nix-init-0.3.3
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
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/488574
base-commit: fcd1e55e17571a81106cb5ff9f64cac27025f39b
