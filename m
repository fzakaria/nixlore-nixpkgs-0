From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jftui: 0.7.6 -> 0.7.7
Date: Sun, 22 Nov 2026 09:26:58 +0000
Message-ID: <591541.c7077155580@nixpkgs.nixlore.dev>
In-Reply-To: <591541@nixpkgs.nixlore.dev>
References: <591541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591541#issuecomment-7077155580
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591541`
Commit: [`0b90b9381f53dc93830ec6c0c6634526b5a8a2eb`](https://github.com/NixOS/nixpkgs/commit/0b90b9381f53dc93830ec6c0c6634526b5a8a2eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0b90b9381f53dc93830ec6c0c6634526b5a8a2eb..pull/591541/head))
Merge: [`172fc7207a5393e46800bd9bd7cb068c84ccca18`](https://github.com/NixOS/nixpkgs/commit/172fc7207a5393e46800bd9bd7cb068c84ccca18)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45006304053/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/givi2yn3k1ljqwnh8fcww6fic0lcbl3v-jftui-0.7.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xad5b0fwr8lzjhrm4pk0n60x69kfbma3-jftui-0.7.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w9x61i086nbjkkadp35bgyz0b98l290s-jftui-0.7.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jftui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jftui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jftui
