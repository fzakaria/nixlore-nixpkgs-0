From: "ntsk" <ntsk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tree-sitter-grammars.tree-sitter-vcl: init at 0.4.0
Date: Thu, 07 May 2026 14:53:07 +0000
Message-ID: <517714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517714
X-GitHub-Login: ntsk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the [tree-sitter grammar](https://github.com/ntsk/tree-sitter-vcl) for VCL (Varnish Configuration Language).

It is included in the tree-sitter parser list on their wiki:
https://github.com/tree-sitter/tree-sitter/wiki/List-of-parsers


Grammar source: https://github.com/ntsk/tree-sitter-vcl
Release: https://github.com/ntsk/tree-sitter-vcl/releases/tag/v0.4.0

## Things done

- Built on platform:
  - [x] aarch64-darwin
- [x] Ran `nixpkgs-review` on this PR
- [x] Tested basic functionality of all binary files
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md)

---

`nixpkgs-review` result on `aarch64-darwin`:

✅ 6 packages built, 0 failed:
- `tree-sitter-grammars.tree-sitter-vcl`
- `python313Packages.tree-sitter-grammars.tree-sitter-vcl` (and `.dist`)
- `python314Packages.tree-sitter-grammars.tree-sitter-vcl` (and `.dist`)
- `diffsitter`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/517714
base-commit: a35af4fe1007b9d72f6e7348414b177ecf8343f7
