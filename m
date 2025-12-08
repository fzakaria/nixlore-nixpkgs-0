From: "mkannwischer" <mkannwischer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `scipopt-zimpl`
Date: Mon, 08 Dec 2025 08:29:24 +0000
Message-ID: <468908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468908
X-GitHub-Login: mkannwischer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

`scipopt.zimpl` fails to build on `aarch64-darwin` due to a test failure.

## Build failure

```
Test metaio (lp) FAIL
...
FAILURE! Only 194 of 195 tests passed
```

## Steps to reproduce

```bash
nix build nixpkgs#scipopt.zimpl --system aarch64-darwin
```

## Additional context

- nixpkgs revision: `d9bc5c7dceb30d8d6fafa10aeb6aa8a48c218454` (nixos-25.11)
- The `metaio (out)` test passes, only `metaio (lp)` fails

## Metadata

- System: aarch64-darwin (macOS on Apple Silicon)
- Darwin version: 25.0.0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/468908
