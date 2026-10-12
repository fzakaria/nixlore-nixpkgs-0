From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.devtools: 0.12.2 -> 0.13.0
Date: Mon, 12 Oct 2026 09:01:05 +0000
Message-ID: <572997.c6121065046@nixpkgs.nixlore.dev>
In-Reply-To: <572997@nixpkgs.nixlore.dev>
References: <572997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572997#issuecomment-6121065046
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

torchrl does build locally, so this shouldn't be a problem.

## :x: `nixpkgs-review` result for [#572997](https://github.com/NixOS/nixpkgs/pull/572997)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 572997`
Commit: [`d06df7c0f4bd560b12158d4c29fc8876279944db`](https://github.com/NixOS/nixpkgs/commit/d06df7c0f4bd560b12158d4c29fc8876279944db) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d06df7c0f4bd560b12158d4c29fc8876279944db..pull/572997/head))
Merge: [`718b3be5dcc7d4f10a664b6386fc86c51707780b`](https://github.com/NixOS/nixpkgs/commit/718b3be5dcc7d4f10a664b6386fc86c51707780b)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/38181622583/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.torchrl

  :white_check_mark: 7 packages built:

- python313Packages.devtools
- python313Packages.kserve
- python313Packages.prometheus-fastapi-instrumentator
- python313Packages.vllm
- python314Packages.devtools
- python314Packages.prometheus-fastapi-instrumentator
- vllm

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.devtools
- python313Packages.prometheus-fastapi-instrumentator
- python314Packages.devtools
- python314Packages.prometheus-fastapi-instrumentator

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.devtools
- python314Packages.devtools
