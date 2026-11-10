From: "definfo" <definfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk27: init at 27.0.1.1+4
Date: Tue, 10 Nov 2026 02:30:43 +0000
Message-ID: <565775.c6757286135@nixpkgs.nixlore.dev>
In-Reply-To: <565775@nixpkgs.nixlore.dev>
References: <565775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565775#issuecomment-6757286135
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  ## :x: `nixpkgs-review` result

  Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

  Command: `nixpkgs-review pr 565775`
  Commit: [`104512c9bb8d9920836a91992166dde47936a298`](https://github.com/NixOS/nixpkgs/commit/104512c9bb8d9920836a91992166dde47936a298) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/104512c9bb8d9920836a91992166dde47936a298..pull/565775/head))
  Merge: [`f2351ae675c1fb519a7aae230ef597d861379163`](https://github.com/NixOS/nixpkgs/commit/f2351ae675c1fb519a7aae230ef597d861379163)

  Logs: https://github.com/definfo/nixpkgs-review-gha/actions/runs/42742014144/attempts/1

  ---
  ### `x86_64-linux`

    :x: 4 packages failed to build:

- jdk27 (javaPackages.compiler.openjdk27, openjdk27)
- jre27_minimal
- jdk27_headless (openjdk27_headless)
- openjfx27 (javaPackages.openjfx27)

  ---
  ### `aarch64-linux`

    :x: 4 packages failed to build:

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
