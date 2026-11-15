From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spicetify-cli: 2.46.4 -> 2.46.7
Date: Sun, 15 Nov 2026 00:28:45 +0000
Message-ID: <587997.c6886594852@nixpkgs.nixlore.dev>
In-Reply-To: <587997@nixpkgs.nixlore.dev>
References: <587997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587997#issuecomment-6886594852
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587997`
Commit: [`9a66ed036147139beed0b68345941800a8b58173`](https://github.com/NixOS/nixpkgs/commit/9a66ed036147139beed0b68345941800a8b58173) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9a66ed036147139beed0b68345941800a8b58173..pull/587997/head))
Merge: [`e689613fafa5b625e19f3930b2fe1de41642f688`](https://github.com/NixOS/nixpkgs/commit/e689613fafa5b625e19f3930b2fe1de41642f688)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43657827108/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cpcrwy4hdcp40s5bfydvwi2gysx2w8pa-spicetify-cli-2.46.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pym2mr6406d8zbban3w703yflmbfan69-spicetify-cli-2.46.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dm0vgblb6pz6kp8c7ix3gm0wvivrf43k-spicetify-cli-2.46.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- spicetify-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- spicetify-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- spicetify-cli
