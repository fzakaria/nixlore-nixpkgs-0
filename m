From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] iverilog: 12.0 -> 13.0
Date: Fri, 06 Mar 2026 10:26:34 +0000
Message-ID: <497168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497168
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/steveicarus/iverilog/releases/tag/v13_0

### Description
This PR updates Icarus Verilog to version 13.0 and adds a fix to the test suite.

### Changes
- **Version Update**: 12.0 -> 13.0.
- **Security**: Removed the `format-security` patch as it has been merged upstream.

### Verification
- [x] `nix-build -A iverilog` succeeds on `x86_64-linux`.
- [x] `installCheckPhase` passes with 0 regressions.
- [x] `nix-instantiate --eval -A iverilog.version` returns `"13.0"`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/497168
base-commit: 54bc12da8ac86ecefd4439834d413d53df3bce54
