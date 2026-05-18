From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] docker_28: drop
Date: Mon, 18 May 2026 15:00:22 +0000
Message-ID: <521611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521611
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

docker 28.x is no longer maintained since November 2025[1].

[1] https://github.com/moby/moby/commit/941805303910a3749ed8fa9669d078015f6f268c
```
❯ nix build -f . docker_28
error:
       … while evaluating an expression to select 'recurseForDerivations' on it
         at /home/teutat3s/CodeRoom/github.com/NixOS/nixpkgs/pkgs/top-level/aliases.nix:27:8:
           26|     alias:
           27|     if alias.recurseForDerivations or false then
             |        ^
           28|       lib.removeAttrs alias [ "recurseForDerivations" ]

       … while evaluating alias
         at /home/teutat3s/CodeRoom/github.com/NixOS/nixpkgs/pkgs/top-level/aliases.nix:27:8:
           26|     alias:
           27|     if alias.recurseForDerivations or false then
             |        ^
           28|       lib.removeAttrs alias [ "recurseForDerivations" ]

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: 'docker_28' has been removed because it has been unmaintained since November 2025. Use docker_29 or newer instead.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/521611
base-commit: 2faa992770d4d365e41399afba18db6841b4c8be
