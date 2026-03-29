From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] enpass: set mainProgram to `Enpass`
Date: Sun, 29 Mar 2026 16:04:51 +0000
Message-ID: <504737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504737
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I set the `mainProgram` of `enpass` to `Enpass`.

>
  ```sh
  $ ls -la $(NIXPKGS_ALLOW_UNFREE=1 nix path-info nixpkgs#enpass --impure)/bin
  total 90384
  dr-xr-xr-x 1 root root      122 Jän  1  1970 .
  dr-xr-xr-x 1 root root       16 Jän  1  1970 ..
  -r-xr-xr-x 2 root root 82098088 Jän  1  1970 .Enpass-wrapped
  -r-xr-xr-x 2 root root     2206 Jän  1  1970 Enpass
  -r-xr-xr-x 2 root root  5232088 Jän  1  1970 importer_enpass
  -r--r--r-- 2 root root      167 Jän  1  1970 qt.conf
  -r-xr-xr-x 2 root root  5206936 Jän  1  1970 wifisyncserver_bin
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504737
base-commit: bd9ec57806870b16256899df4f03cff5c1f8d0d3
