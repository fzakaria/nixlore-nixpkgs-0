From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] python3Packages.{langchain,langgraph}*: update
Date: Tue, 28 Apr 2026 00:34:16 +0000
Message-ID: <514264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514264
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*  python3Packages.langchain-anthropic: 1.4.0 -> 1.4.1
*  python3Packages.langgraph-prebuilt: 1.0.9 -> 1.0.12
*  python3Packages.langgraph-runtime-inmem: 0.27.3 -> 0.28.0
*  python3Packages.langgraph-checkpoint: 4.0.2 -> 4.0.3
*  python3Packages.langgraph: 1.1.6 -> 1.1.10
*  python3Packages.langchain-huggingface: 1.2.1 -> 1.2.2
*  python3Packages.langchain-google-genai: 4.2.1 -> 4.2.2
*  python3Packages.langchain-fireworks: 1.1.0 -> 1.2.0
*  python3Packages.langchain-classic: 1.0.3 -> 1.0.4
*  python3Packages.langchain-aws: 1.4.4 -> 1.4.5
*  python3Packages.langchain-openai: 1.1.12 -> 1.2.0
*  python3Packages.langchain-tests: 1.1.6 -> 1.1.7
*  python3Packages.langchain-core: 1.2.27 -> 1.3.1
*  python3Packages.langchain-text-splitters: 1.1.1 -> 1.1.2
*  python3Packages.langchain-protocol: init at 0.0.12

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/514264
base-commit: a306ab7713aa08f1af9eff2044ca371d0790f1e1
