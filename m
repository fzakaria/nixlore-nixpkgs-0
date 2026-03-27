From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: idris2Packages: consider using rapid codegen
Date: Fri, 27 Mar 2026 01:56:16 +0000
Message-ID: <503923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503923
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.sr.ht/~cypheon/rapid is an idris codegen that uses LLVM to compile directly to binaries, instead of the default idris codegen which compiles to chez scheme. It might be worth making use of rapid standard while there are still very few idris packages, as this eliminates a runtime dependency on chez scheme which has occasionally caused me issues.

CC idris2 maintainers @fabianhjr @wchresta @mattpolzin @RossSmyth

---
GitHub: https://github.com/NixOS/nixpkgs/issues/503923
