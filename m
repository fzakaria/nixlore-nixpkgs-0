From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.*-oss: 2025.3.* -> 2026.1.*; migrate build process to bazel_8
Date: Sun, 14 Jun 2026 21:22:33 +0000
Message-ID: <531637.c4703120189@nixpkgs.nixlore.dev>
In-Reply-To: <531637@nixpkgs.nixlore.dev>
References: <531637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531637#issuecomment-4703120189
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531637 -p jetbrains.idea-oss -p jetbrains.pycharm-oss -p bazel_8.tests.java -p bazel_8.tests.rust -p bazel_8.tests.cpp`
Commit: [`cad1c12bc54adf265c3a963afcdd4652bf034d87`](https://github.com/NixOS/nixpkgs/commit/cad1c12bc54adf265c3a963afcdd4652bf034d87) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cad1c12bc54adf265c3a963afcdd4652bf034d87..pull/531637/head))
Merge: [`b5dd879cd9be53c6973c865b46ab67b8fd2fa3d3`](https://github.com/NixOS/nixpkgs/commit/b5dd879cd9be53c6973c865b46ab67b8fd2fa3d3)

Triggered by @theCapypara (3512122)
Logs: https://github.com/theCapypara/nixpkgs-review-gha/actions/runs/27511038706/attempts/1

---
### `x86_64-linux`
:x: 3 packages failed to build:

- bazel_8.tests.rust
- jetbrains.idea-oss
- jetbrains.pycharm-oss
:white_check_mark: 2 packages built:

- bazel_8.tests.cpp
- bazel_8.tests.java

---
### `aarch64-linux`
:x: 1 package failed to build:

- bazel_8.tests.java
:white_check_mark: 1 package built:

- bazel_8.tests.cpp

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- bazel_8.tests.java
- bazel_8.tests.rust
:white_check_mark: 1 package built:

- bazel_8.tests.cpp

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- bazel_8.tests.java
- bazel_8.tests.rust
:white_check_mark: 1 package built:

- bazel_8.tests.cpp
