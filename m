From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] requests-hardened: fix build with current uv-build
Date: Wed, 21 Oct 2026 02:57:04 +0000
Message-ID: <576636.c6306893876@nixpkgs.nixlore.dev>
In-Reply-To: <576636@nixpkgs.nixlore.dev>
References: <576636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576636#issuecomment-6306893876
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 576636 --tests`
Commit: [`24a32198955c7efcba2e9a4590d19a36d3e3f0ce`](https://github.com/NixOS/nixpkgs/commit/24a32198955c7efcba2e9a4590d19a36d3e3f0ce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24a32198955c7efcba2e9a4590d19a36d3e3f0ce..pull/576636/head))
Merge: [`8e3b8b8f036a25c5e81056a4daa594984339a358`](https://github.com/NixOS/nixpkgs/commit/8e3b8b8f036a25c5e81056a4daa594984339a358)

Logs: https://github.com/ryand56/nixpkgs-review-gha/actions/runs/39532842492/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 3 tests built:

- tandoor-recipes.tests.tandoor-recipes
- tandoor-recipes.tests.tandoor-recipes-script-name
- tandoor-recipes.tests.tandoor-recipes-media

  :white_check_mark: 3 packages built:

- python314Packages.requests-hardened
- python313Packages.requests-hardened
- tandoor-recipes

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.requests-hardened
- python313Packages.requests-hardened
- tandoor-recipes

  :grey_question: 3 packages not supported on this runner:

- tandoor-recipes.tests.tandoor-recipes
- tandoor-recipes.tests.tandoor-recipes-script-name
- tandoor-recipes.tests.tandoor-recipes-media

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- python313Packages.requests-hardened
- python314Packages.requests-hardened
- tandoor-recipes

  :grey_question: 3 packages not supported on this runner:

- tandoor-recipes.tests.tandoor-recipes
- tandoor-recipes.tests.tandoor-recipes-media
- tandoor-recipes.tests.tandoor-recipes-script-name
