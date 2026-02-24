From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mhabit: 1.23.6+145 -> 1.23.8+148
Date: Tue, 24 Feb 2026 20:55:45 +0000
Message-ID: <489501.c3954679711@nixpkgs.nixlore.dev>
In-Reply-To: <489501@nixpkgs.nixlore.dev>
References: <489501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489501#issuecomment-3954679711
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489501`
Commit: [`ea14a0e9a426c084a0d3dab6d4a98ea00ef3f999`](https://github.com/NixOS/nixpkgs/commit/ea14a0e9a426c084a0d3dab6d4a98ea00ef3f999) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea14a0e9a426c084a0d3dab6d4a98ea00ef3f999..pull/489501/head))
Merge: [`f9dc8d04eb177ec88ed6d6908e3a41bc6f50919d`](https://github.com/NixOS/nixpkgs/commit/f9dc8d04eb177ec88ed6d6908e3a41bc6f50919d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/22369564153

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489501-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qx49jq8zd9vv4laihzw843a1mp8zcg1r-mhabit-1.23.8+148 \
  /nix/store/9mxy12bbwy78r3c1xxrpbw933rm4qk0y-mhabit-1.23.8+148-debug \
  /nix/store/2qy8rijvyz4rzwr7qql1jz0xaxx6dn6h-mhabit-1.23.8+148-pubcache
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489501-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8lyyk1d2lsihp93fsr9lwygzran6pah3-mhabit-1.23.8+148 \
  /nix/store/v9a0fzg4515iwmf2dds0cs391mxfks53-mhabit-1.23.8+148-debug \
  /nix/store/ybxpd33dqbr1nvivlv9p33m6mx0iavbi-mhabit-1.23.8+148-pubcache
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- mhabit
- mhabit.debug
- mhabit.pubcache

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- mhabit
- mhabit.debug
- mhabit.pubcache
