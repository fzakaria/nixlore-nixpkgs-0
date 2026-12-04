From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disktree: 0.11.0 -> 1.5.0
Date: Fri, 04 Dec 2026 11:14:20 +0000
Message-ID: <595017.c7409821671@nixpkgs.nixlore.dev>
In-Reply-To: <595017@nixpkgs.nixlore.dev>
References: <595017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595017#issuecomment-7409821671
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6b35390`](https://github.com/Defelo/nixpkgs-review-gha/commit/6b35390e72e1cef2461a3ad41fdaf59c145f17c2))

Command: `nixpkgs-review pr 595017`
Commit: [`07ead5db9d5dc084a0ed0a28b4b591720a0913f4`](https://github.com/NixOS/nixpkgs/commit/07ead5db9d5dc084a0ed0a28b4b591720a0913f4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/07ead5db9d5dc084a0ed0a28b4b591720a0913f4..pull/595017/head))
Merge: [`e34165510567b0ac8f543fc2906b0f6560654a18`](https://github.com/NixOS/nixpkgs/commit/e34165510567b0ac8f543fc2906b0f6560654a18)

Triggered by @kleinbem (1173376)
Logs: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/47321523973/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/z78jxsl1ayrwxnyzfzy8xw5f1cw3z3hf-disktree-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/90z1rxhbqkg97lk8wjvndiayxl6qsq4d-disktree-1.5.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- disktree

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- disktree

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
