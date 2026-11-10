From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk27: init at 27.0.1.1+4
Date: Tue, 10 Nov 2026 05:16:46 +0000
Message-ID: <565775.c6759664488@nixpkgs.nixlore.dev>
In-Reply-To: <565775@nixpkgs.nixlore.dev>
References: <565775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565775#issuecomment-6759664488
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 565775`
Commit: [`c205da85d375414a7cb673e8c8e076cfaabe914d`](https://github.com/NixOS/nixpkgs/commit/c205da85d375414a7cb673e8c8e076cfaabe914d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c205da85d375414a7cb673e8c8e076cfaabe914d..pull/565775/head))
Merge: [`9db7dab56caefcc92c2da14eb0d7787fea9b9575`](https://github.com/NixOS/nixpkgs/commit/9db7dab56caefcc92c2da14eb0d7787fea9b9575)

Triggered by @definfo (66514911)
Logs: https://github.com/definfo/nixpkgs-review-gha/actions/runs/42760689413/attempts/1

---
### `x86_64-linux`
:x: 4 packages failed to build:

- jdk27 (javaPackages.compiler.openjdk27, openjdk27)
- jdk27_headless (openjdk27_headless)
- jre27_minimal
- openjfx27 (javaPackages.openjfx27)

---
### `aarch64-linux`
:x: 4 packages failed to build:

- jdk27 (javaPackages.compiler.openjdk27, openjdk27)
- jdk27_headless (openjdk27_headless)
- jre27_minimal
- openjfx27 (javaPackages.openjfx27)

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- jdk27 (javaPackages.compiler.openjdk27, jdk27_headless, openjdk27, openjdk27_headless)
- jre27_minimal
