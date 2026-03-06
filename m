From: "aduarterengifo" <aduarterengifo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.litellm: 1.80.0 -> 1.81.14
Date: Fri, 06 Mar 2026 20:40:58 +0000
Message-ID: <497351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497351
X-GitHub-Login: aduarterengifo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated litellm from 1.80.0 to 1.81.14.

https://github.com/BerriAI/litellm/releases/tag/v1.81.14-stable

Also updated the tag format from `v${version}-stable.1` to `v${version}-stable`

```sh
$ ./result/bin/litellm --help
  Usage: litellm [OPTIONS]
  ...

  $ ./result/bin/litellm --version
  LiteLLM: Current Version = 1.81.14
```

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/497351
base-commit: 092c1a879bd229ef8a84d4ebe5ca9fc29a4707c2
