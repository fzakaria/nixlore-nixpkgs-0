From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermostLatest: 12.0.1 -> 12.0.2
Date: Sat, 07 Nov 2026 07:01:30 +0000
Message-ID: <584236.c6703672640@nixpkgs.nixlore.dev>
In-Reply-To: <584236@nixpkgs.nixlore.dev>
References: <584236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584236#issuecomment-6703672640
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584236`
Commit: [`835b700278e016309f9b8b66a4907ac32fb7b336`](https://github.com/NixOS/nixpkgs/commit/835b700278e016309f9b8b66a4907ac32fb7b336) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/835b700278e016309f9b8b66a4907ac32fb7b336..pull/584236/head))
Merge: [`7ae76d44047a8b9acc324a6117870d15215d70ba`](https://github.com/NixOS/nixpkgs/commit/7ae76d44047a8b9acc324a6117870d15215d70ba)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42348863656/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hjm4n3qkp6j55jf73ik7bciz1a8wys37-mattermost-12.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9xiq92nkx54ynhlkaxp5a4hbvybxp95x-mattermost-12.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mattermostLatest

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mattermostLatest
