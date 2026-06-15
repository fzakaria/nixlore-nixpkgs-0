From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sensu-go-cli: 6.14.1 -> 6.14.2
Date: Mon, 15 Jun 2026 16:24:34 +0000
Message-ID: <531999.c4710027726@nixpkgs.nixlore.dev>
In-Reply-To: <531999@nixpkgs.nixlore.dev>
References: <531999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531999#issuecomment-4710027726
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531999`
Commit: [`569e6ff534276ac09f7f33177599de85e1ed540b`](https://github.com/NixOS/nixpkgs/commit/569e6ff534276ac09f7f33177599de85e1ed540b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/569e6ff534276ac09f7f33177599de85e1ed540b..pull/531999/head))
Merge: [`6c9d898454d571313ea2f42b0387e97266e781ea`](https://github.com/NixOS/nixpkgs/commit/6c9d898454d571313ea2f42b0387e97266e781ea)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27559657672/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qivam7s175qgxd9vhpg03bd6bdahcb5s-sensu-go-agent-6.14.2 \
  /nix/store/qn4p92q471pqzid4ba0y3im2amnkj7m6-sensu-go-backend-6.14.2 \
  /nix/store/kjvpyqm1arpgbrw3q9jjnlfx5s2wmlk0-sensu-go-cli-6.14.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/pisxy1f7xmdvrk8dihncqb3y5l2dgs11-sensu-go-backend-6.14.2 \
  /nix/store/wki4fjgx0pkga6na8cqv94jnjq216xih-sensu-go-cli-6.14.2 \
  /nix/store/yn7v7ynb1v6dw6gy8gqmbzqq1bchps3h-sensu-go-agent-6.14.2
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/nv782q273624mip1m9azi3m84g8y69hn-sensu-go-agent-6.14.2 \
  /nix/store/kyifvd2sxfb85qpvdkjky1iqbm7xm6kf-sensu-go-cli-6.14.2 \
  /nix/store/z9gzls7bc3qchfrwfvj56gp6fp1lyfqz-sensu-go-backend-6.14.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ph3zbpzw8iaix5psix6grqgc2yxwp3ag-sensu-go-cli-6.14.2 \
  /nix/store/wjpxzds53g1w398z4mqknm6n2vyixa9h-sensu-go-agent-6.14.2 \
  /nix/store/1azppjlygdn80pnvshf9674h4nsrmm9g-sensu-go-backend-6.14.2
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- sensu-go-agent
- sensu-go-backend
- sensu-go-cli

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- sensu-go-agent
- sensu-go-backend
- sensu-go-cli

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- sensu-go-agent
- sensu-go-backend
- sensu-go-cli

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- sensu-go-agent
- sensu-go-backend
- sensu-go-cli
