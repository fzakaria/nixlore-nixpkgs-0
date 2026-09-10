From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zelph: init at 1.0.1
Date: Thu, 10 Sep 2026 13:07:17 +0000
Message-ID: <561908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561908
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [`zelph`](https://github.com/acrion/zelph), a semantic network system and reasoning engine.

https://github.com/user-attachments/assets/08ce1d8b-e6c1-4d3e-99fe-92a7d748356e

Construct and Generate Graph
```shellSession
zelph 1.0.1
-- REPL mode - type .help for commands, e.g. '.help .deductions' to change what is shown --

zelph> Nix "is a" "Package Manager"
Nix "is a" "Package Manager"
zelph> Nixpkgs "is a" ("collection of" Nix Package)
Nixpkgs "is a" ("collection of" Nix Package)
zelph> NixOS "is built with" Nix
NixOS "is built with" Nix
zelph> .mermaid
  Mermaid HTML: file:///tmp/«NixOS» «is built with» «Nix».html
zelph>
```
> [!NOTE]
> Work done as part of the [Nix@NGI](https://nixos.org/community/teams/ngi/) packaging effort

Assisted-by: nix-init
Assisted-by: LLMs in patching `FetchContent` declarations and building janet from source

Closes: https://github.com/ngi-nix/projects/issues/2319

Pinging @NixOS/ngi-core-members for review.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/561908
base-commit: a79adddd9f66d7dc5ebe33e00bb4fff7381c1b8a
