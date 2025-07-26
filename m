From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] kubernetes: 1.33.0 -> 1.33.3
Date: Sat, 26 Jul 2025 01:23:21 +0000
Message-ID: <428467.c3120916425@nixpkgs.nixlore.dev>
In-Reply-To: <428467@nixpkgs.nixlore.dev>
References: <428467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428467#issuecomment-3120916425
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Holos fails without sandboxing, but that seems unrelated.

## `nixpkgs-review` result for [#428467](https://github.com/NixOS/nixpkgs/pull/428467)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428467 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16533718993

---
### `x86_64-linux`

  :white_check_mark: 15 packages built:

- chart-testing
- gsctl
- holos
- kns
- kubecolor
- kubectl
- kubectl-convert (kubectl-convert.convert, kubectl-convert.man, kubectl.convert)
- kubectl.man
- kubernetes
- kubernetes.man
- kubernetes.pause
- kubetail
- litmusctl
- nuv
- tubekit

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- chart-testing
- gsctl
- holos
- kns
- kubecolor
- kubectl
- kubectl-convert (kubectl-convert.convert, kubectl-convert.man, kubectl.convert)
- kubectl.man
- kubernetes
- kubernetes.man
- kubernetes.pause
- kubetail
- litmusctl
- nuv
- tubekit

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 11 packages built:

- chart-testing
- holos
- kns
- kubecolor
- kubectl
- kubectl-convert (kubectl-convert.convert, kubectl-convert.man, kubectl.convert)
- kubectl.man
- kubetail
- litmusctl
- nuv
- tubekit

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 11 packages built:

- chart-testing
- holos
- kns
- kubecolor
- kubectl
- kubectl-convert (kubectl-convert.convert, kubectl-convert.man, kubectl.convert)
- kubectl.man
- kubetail
- litmusctl
- nuv
- tubekit
