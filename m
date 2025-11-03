From: "rv32ima" <rv32ima@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] step-kms-plugin: fix broken status on darwin
Date: Mon, 03 Nov 2025 20:03:46 +0000
Message-ID: <458225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458225
X-GitHub-Login: rv32ima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the broken status on Darwin for `step-kms-plugin` by setting the include flags properly such that the package can build.

## Things done

- Built on platform:
  - [x] aarch64-darwin
  - [x] x86_64-darwin
- Tested, as applicable:
  - [x] [Package tests] at `passthru.tests`.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/458225
base-commit: fc1942a4c9016b599567fa9eb058a12e363629ad
