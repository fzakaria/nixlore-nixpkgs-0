From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endless-sky: 0.11.2 -> 0.11.3
Date: Tue, 03 Nov 2026 13:11:31 +0000
Message-ID: <568287.c6604729305@nixpkgs.nixlore.dev>
In-Reply-To: <568287@nixpkgs.nixlore.dev>
References: <568287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568287#issuecomment-6604729305
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 568287`
Commit: [`2009468c9c98683bddcaaa47fac4f6d34fcc3de7`](https://github.com/NixOS/nixpkgs/commit/2009468c9c98683bddcaaa47fac4f6d34fcc3de7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2009468c9c98683bddcaaa47fac4f6d34fcc3de7..pull/568287/head))
Merge: [`74cbb51949df864306dbbceb6dfb26a7297ed7d0`](https://github.com/NixOS/nixpkgs/commit/74cbb51949df864306dbbceb6dfb26a7297ed7d0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41639399029/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lv4gr5rn8c9r47q3cgwjz0zhy00y7l86-endless-sky-0.11.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3s4z3g3f1gnj3xzg5m3jh2gah8gr683c-endless-sky-0.11.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vzglw6crwvzjc4rgmaivjxa4cqbsbxpb-endless-sky-0.11.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- endless-sky

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- endless-sky

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- endless-sky
