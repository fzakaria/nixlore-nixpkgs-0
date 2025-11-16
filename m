From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "llama-cpp: 6981 -> 7062"
Date: Sun, 16 Nov 2025 00:41:01 +0000
Message-ID: <462096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462096
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#461791

This bump broke Darwin builds.

```
ld: malformed 64-bit a.b.c.d.e version number: 0.0.7062
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/462096
base-commit: 0e3fc2f32d9f1cf7c4c16aa8d80b64c1d0dd6d76
