From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ssm-agent: 3.3.5226.0 -> 3.3.5828.0
Date: Sat, 31 Oct 2026 20:23:45 +0000
Message-ID: <567504.c6548684429@nixpkgs.nixlore.dev>
In-Reply-To: <567504@nixpkgs.nixlore.dev>
References: <567504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567504#issuecomment-6548684429
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 567504`
Commit: [`5a5346073a2313a55d6333968abc163b6d10a612`](https://github.com/NixOS/nixpkgs/commit/5a5346073a2313a55d6333968abc163b6d10a612) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a5346073a2313a55d6333968abc163b6d10a612..pull/567504/head))
Merge: [`5f9477024865973e871d707b6055fd4bd57e80e0`](https://github.com/NixOS/nixpkgs/commit/5f9477024865973e871d707b6055fd4bd57e80e0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41238225320/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c5ic3bj9hfhyyy3an24bv1qivngxsy1v-amazon-ssm-agent-3.3.5700.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mkmhpw5qz4j176ba6lihdxm7hpzaly0k-amazon-ssm-agent-3.3.5700.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1vrzc1rj0hhv5pbdspmb5zwdcnx157bq-amazon-ssm-agent-3.3.5700.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- amazon-ssm-agent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- amazon-ssm-agent

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- amazon-ssm-agent
