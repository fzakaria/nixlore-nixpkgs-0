From: "fluffy-den" <fluffy-den@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maintainers: add fluffy-den
Date: Wed, 02 Dec 2026 21:08:55 +0000
Message-ID: <596805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596805
X-GitHub-Login: fluffy-den
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I would like to add myself as a maintainer. I am an R&D engineer at Aerospline, where I build a 3D robotic engine for roboticists. I will mostly maintain packages for robotics development, such as [genesis-world](https://github.com/Genesis-Embodied-AI/genesis-world) and its dependencies, but also Python packages that I find useful. I use [jurigged](https://github.com/breuleux/jurigged) to power my hot-reloading engine, genesis-world for the robotic physics world, and [import-linter](https://github.com/import-linter/import-linter) to break up imports and lazy imports more easily.

## Related pull requests

- genesis-world and its dependency chain: https://github.com/NixOS/nixpkgs/pull/596808
- jurigged, codefind and ovld: https://github.com/NixOS/nixpkgs/pull/596806
- pyrenderdocapp: https://github.com/NixOS/nixpkgs/pull/596809
- import-linter and grimp: https://github.com/NixOS/nixpkgs/pull/596810

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- [x] Added the entry with a separate `maintainers: add fluffy-den` commit.

## Verification

```console
$ nix-instantiate --parse maintainers/maintainer-list.nix
$ nix eval --impure --expr '(import ./. {}).lib.maintainers.fluffy-den.github'
"fluffy-den"
```

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596805
base-commit: 381052ee05ead96404e340c2b24d317daaf973d3
