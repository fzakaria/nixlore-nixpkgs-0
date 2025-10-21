From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kaitai-struct-cpp-stl-runtime: init at 0.11
Date: Tue, 21 Oct 2025 15:38:48 +0000
Message-ID: <454243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454243
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
$ tree result
result
├── include
│   └── kaitai
│       ├── exceptions.h
│       ├── kaitaistream.h
│       └── kaitaistruct.h
└── lib
    ├── libkaitai_struct_cpp_stl_runtime.so
    └── pkgconfig
        └── kaitai-struct-cpp-stl-runtime.pc

5 directories, 5 files

$ cat result/lib/pkgconfig/kaitai-struct-cpp-stl-runtime.pc 
includedir=/nix/store/dqdm4x9xkrgf8h32fb835d77pb9n4shm-kaitai-struct-cpp-stl-runtime-0.11/include
libdir=/nix/store/dqdm4x9xkrgf8h32fb835d77pb9n4shm-kaitai-struct-cpp-stl-runtime-0.11/lib
prefix=/nix/store/dqdm4x9xkrgf8h32fb835d77pb9n4shm-kaitai-struct-cpp-stl-runtime-0.11

Cflags: -I/nix/store/dqdm4x9xkrgf8h32fb835d77pb9n4shm-kaitai-struct-cpp-stl-runtime-0.11/include
Description: Kaitai Struct C++ STL Runtime Library
Libs: -L/nix/store/dqdm4x9xkrgf8h32fb835d77pb9n4shm-kaitai-struct-cpp-stl-runtime-0.11/lib -lkaitai_struct_cpp_stl_runtime
Name: kaitai-struct-cpp-stl-runtime
Version: 0.11
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/454243
base-commit: a16832d5a3d3395689d3845ff4e05f5b025e0ad2
