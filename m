From: "MostlyKIGuess" <MostlyKIGuess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] code2prompt: update to 4.2.0
Date: Sat, 20 Dec 2025 07:51:37 +0000
Message-ID: <472632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472632
X-GitHub-Login: MostlyKIGuess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates code2prompt from 1.1.0 to 4.2.0.

Upstream has significantly evolved since the last packaged version and now
uses a Cargo workspace layout. The derivation was updated to build the correct
crate from the workspace and to use the upstream Cargo.lock.

Vendored OpenSSL is explicitly disabled so the build uses nixpkgs’ OpenSSL
instead of compiling OpenSSL from source.

Tested on x86_64-linux:
- nix build .#code2prompt
- ./result/bin/code2prompt --help

---
GitHub: https://github.com/NixOS/nixpkgs/pull/472632
base-commit: 9466ae74c351a97e4512396819d5c16e545cc763
