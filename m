From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kulala-fmt: 1.4.0 -> 2.11.0
Date: Sat, 23 May 2026 12:35:42 +0000
Message-ID: <523348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523348
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Updates `kulala-fmt` from `1.4.0` to `2.11.0`.

Supersedes #391575 and #468879:

- uses #468879's version target, `2.11.0`
- uses #391575's build-system correction: upstream is now a JavaScript/Bun project, not the old Go project
- avoids adding a generated `package-lock.json`

## Things done

- Built on platform:
  - [x] `aarch64-darwin`
  - [x] `x86_64-darwin`
  - [x] `aarch64-linux`
  - [x] `x86_64-linux`
- Tested basic functionality:
  - [x] `kulala-fmt --version` returns `2.11.0` on all four platforms above
- Ran `nixpkgs-review rev HEAD`.
  - Result: `1 package updated: kulala-fmt (1.4.0 -> 2.11.0)`

Used AI for help in preparing PR

---
GitHub: https://github.com/NixOS/nixpkgs/pull/523348
base-commit: 74312ffae3b914a9b0ad5223dea1490d959f29b5
