From: "definfo" <definfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk27: init at 27.0.1.1+4
Date: Wed, 21 Oct 2026 18:25:32 +0000
Message-ID: <565775.c6323423105@nixpkgs.nixlore.dev>
In-Reply-To: <565775@nixpkgs.nixlore.dev>
References: <565775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565775#issuecomment-6323423105
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 565775`
Commit: [`315aca659c312d9dc643cad216f83d8c7aaaa6a9`](https://github.com/NixOS/nixpkgs/commit/315aca659c312d9dc643cad216f83d8c7aaaa6a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/315aca659c312d9dc643cad216f83d8c7aaaa6a9..pull/565775/head))
Merge: [`14005286123539c3e0a566e11c14d2c2a660814e`](https://github.com/NixOS/nixpkgs/commit/14005286123539c3e0a566e11c14d2c2a660814e)

Logs: https://github.com/definfo/nixpkgs-review-gha/actions/runs/39644141086/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- jdk27 (javaPackages.compiler.openjdk27, openjdk27)
- jdk27_headless (openjdk27_headless)
- jre27_minimal
- openjfx27 (javaPackages.openjfx27)

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- jdk27 (javaPackages.compiler.openjdk27, openjdk27)
- jre27_minimal
- jdk27_headless (openjdk27_headless)
- openjfx27 (javaPackages.openjfx27)

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- jdk27 (javaPackages.compiler.openjdk27, jdk27_headless, openjdk27, openjdk27_headless)
- jre27_minimal
