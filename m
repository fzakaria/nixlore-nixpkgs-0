From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snis-unwrapped: 1.0.9 -> 1.1.1
Date: Fri, 23 Oct 2026 03:10:32 +0000
Message-ID: <558780.c6356452060@nixpkgs.nixlore.dev>
In-Reply-To: <558780@nixpkgs.nixlore.dev>
References: <558780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558780#issuecomment-6356452060
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558780`
Commit: [`0531d97b19c7bfbae97d4c766d5eceb746e1c364`](https://github.com/NixOS/nixpkgs/commit/0531d97b19c7bfbae97d4c766d5eceb746e1c364) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0531d97b19c7bfbae97d4c766d5eceb746e1c364..pull/558780/head))
Merge: [`ec33e64b71eed8b95f7c229ab83c07a84b3ea2bd`](https://github.com/NixOS/nixpkgs/commit/ec33e64b71eed8b95f7c229ab83c07a84b3ea2bd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39893231770/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v2qhidc88rd9p55ja1m6z6f7yr0l1fwk-snis-1.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k1yk483l28hzjb6fxgcfqwmzzb3zfc3q-snis-1.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- snis-unwrapped

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- snis-unwrapped

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
