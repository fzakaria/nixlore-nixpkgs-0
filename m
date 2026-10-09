From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerouting: 2.4.1 -> 2.5.0
Date: Fri, 09 Oct 2026 05:48:54 +0000
Message-ID: <571996.c6075140627@nixpkgs.nixlore.dev>
In-Reply-To: <571996@nixpkgs.nixlore.dev>
References: <571996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571996#issuecomment-6075140627
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8d5c5bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/8d5c5bd327a182770c4c97f91d7e5c36455803d4))

Command: `nixpkgs-review pr 571996`
Commit: [`de05c0f1a600c698a5a610b025449a292108ac36`](https://github.com/NixOS/nixpkgs/commit/de05c0f1a600c698a5a610b025449a292108ac36) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de05c0f1a600c698a5a610b025449a292108ac36..pull/571996/head))
Merge: [`928a0323888dff429625c1b4fa4fe0013f003ba7`](https://github.com/NixOS/nixpkgs/commit/928a0323888dff429625c1b4fa4fe0013f003ba7)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/37889833003/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/7mzj14avf2lk19y1imivg21g8b1zki6d-freerouting-2.5.0
```
---
### `aarch64-darwin` (sandbox = false)
:white_check_mark: 1 package built:

- freerouting
