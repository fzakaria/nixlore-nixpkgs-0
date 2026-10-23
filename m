From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snd: 26.6 -> 26.8
Date: Fri, 23 Oct 2026 05:17:03 +0000
Message-ID: <561777.c6357979077@nixpkgs.nixlore.dev>
In-Reply-To: <561777@nixpkgs.nixlore.dev>
References: <561777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561777#issuecomment-6357979077
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561777`
Commit: [`f3323ff0f7bf1c9906f15fabddd277d644236c4e`](https://github.com/NixOS/nixpkgs/commit/f3323ff0f7bf1c9906f15fabddd277d644236c4e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f3323ff0f7bf1c9906f15fabddd277d644236c4e..pull/561777/head))
Merge: [`c7e7f5d1422b1e9ed68dcc3444aa91da75c3940e`](https://github.com/NixOS/nixpkgs/commit/c7e7f5d1422b1e9ed68dcc3444aa91da75c3940e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39904419645/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4g3v90fzs6dp3xcyhfynmpw4wyvjmp6q-snd-26.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qix42b8sm7gnnvg09lhxpp3lzssld1z5-snd-26.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aa8vxsfl38dgjiia3vfgi0zl7glf2cfw-snd-26.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- snd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- snd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- snd
