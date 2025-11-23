From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] python3Packages.{langchain,langgraph}: updates
Date: Sun, 23 Nov 2025 20:11:03 +0000
Message-ID: <464365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464365
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### DRAFT -- Awaiting for prerequisites to be merged

https://github.com/NixOS/nixpkgs/pull/464062
https://github.com/NixOS/nixpkgs/pull/464412

---

[python312Packages.langchain: 1.0.2 -> 1.0.8](https://github.com/NixOS/nixpkgs/pull/464365/commits/026be8bb058c7feb1bc729a0011ea7387a7407b6)
[python312Packages.langchain-core: 1.0.7 -> 1.1.0](https://github.com/NixOS/nixpkgs/pull/464365/commits/26dc82f0ccb60ba0466c8ad98622be22c98381d0)
[python312Packages.langchain-google-genai: 3.0.0 -> 3.1.0](https://github.com/NixOS/nixpkgs/pull/464365/commits/73440d8fad7006e0504bf5476c4013a5d0b27487)
[python312Packages.langchain-tests: 1.0.0 -> 1.0.1](https://github.com/NixOS/nixpkgs/pull/464365/commits/20b4adbe8e798f7c9a3847f3a86475bc1172730c)
[python312Packages.langgraph: 1.0.1 -> 1.0.3](https://github.com/NixOS/nixpkgs/pull/464365/commits/2d7928d1b5b6943e028e43c17515292df145c9de)
[python312Packages.langsmith: 0.4.41 -> 0.4.45](https://github.com/NixOS/nixpkgs/pull/464365/commits/9612bcf4369e583800efc2c71e0ddaa3eaf95a2d)
[python312Packages.langgraph-prebuilt: 1.0.1 -> 1.0.5](https://github.com/NixOS/nixpkgs/pull/464365/commits/4969719f81d02f23b50460a387d300b3d291adc5)
[python312Packages.langgraph-checkpoint-postgres: 3.0.0 -> 3.0.1](https://github.com/NixOS/nixpkgs/pull/464365/commits/b24ed0c142a9a8b75ca99502bec4e0c5c04c0625)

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/464365
base-commit: a098bab3a5f8dad8b9a550351b326e55cf7ba5cc
