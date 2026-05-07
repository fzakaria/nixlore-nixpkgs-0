From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mudlet: 4.19.1 -> 4.20.1
Date: Thu, 07 May 2026 08:54:07 +0000
Message-ID: <517599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517599
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- #475479 
- #516381
- #356387
- Changelogs:
  - https://github.com/Mudlet/Mudlet/releases/tag/Mudlet-4.20.0
  - https://github.com/Mudlet/Mudlet/releases/tag/Mudlet-4.20.1
- Diff: https://hydra.nixos.org/build/326833971

```
/build/source/3rdparty/edbee-lib/vendor/onig/regparse.c: In function 'onig_st_init_strend_table_with_size':
/build/source/3rdparty/edbee-lib/vendor/onig/regparse.c:409:5: error: initialization of 'int (*)(void)' from incompatible pointer type 'int (*)(st_data_t,  st_data_t)' {aka 'int (*)(long unsigned int,  long unsigned int)'} [-Wincompatible-pointer-types]
  409 |     str_end_cmp,
      |     ^~~~~~~~~~~
/build/source/3rdparty/edbee-lib/vendor/onig/regparse.c:409:5: note: (near initialization for 'hashType.compare')
/build/source/3rdparty/edbee-lib/vendor/onig/regparse.c:367:1: note: 'str_end_cmp' declared here
  367 | str_end_cmp(st_data_t xp, st_data_t yp)
      | ^~~~~~~~~~~
/build/source/3rdparty/edbee-lib/vendor/onig/regparse.c:410:5: error: initialization of 'st_index_t (*)(void)' {aka 'long unsigned int (*)(void)'} from incompatible pointer type 'st_index_t (*)(st_data_t)' {aka 'long unsigned int (*)(long unsigned int)'} [-Wincompatible-pointer-types]
  410 |     str_end_hash,
      |     ^~~~~~~~~~~~
/build/source/3rdparty/edbee-lib/vendor/onig/regparse.c:410:5: note: (near initialization for 'hashType.hash')
/build/source/3rdparty/edbee-lib/vendor/onig/regparse.c:391:1: note: 'str_end_hash' declared here
  391 | str_end_hash(st_data_t xp)
      | ^~~~~~~~~~~~
...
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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/517599
base-commit: 834ec19a56f6b4f1f05c5a414440671b1d86126b
