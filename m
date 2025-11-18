From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-normalize: 1.31.3 -> 1.36.0
Date: Tue, 18 Nov 2025 09:21:22 +0000
Message-ID: <462832.c3546403553@nixpkgs.nixlore.dev>
In-Reply-To: <462832@nixpkgs.nixlore.dev>
References: <462832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462832#issuecomment-3546403553
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 462832`
Commit: [`00557ada7d4e9a54a0b0f01e5d231cded8492995`](https://github.com/NixOS/nixpkgs/commit/00557ada7d4e9a54a0b0f01e5d231cded8492995) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/00557ada7d4e9a54a0b0f01e5d231cded8492995..pull/462832/head))
Merge: [`e05ffba9879aaa2161d188c238b4db70ef1fec68`](https://github.com/NixOS/nixpkgs/commit/e05ffba9879aaa2161d188c238b4db70ef1fec68)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19460479154

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-462832-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6vappfzlnh4vxg4mhzz1jwa6707wbhbd-ffmpeg-normalize-1.36.0 \
  /nix/store/vpbshy2r915xf7r0k1h2j6hpbzsm9rc8-ffmpeg-normalize-1.36.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-462832-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hzfjds1i748sbhbfi5h3y380lxlqblrg-ffmpeg-normalize-1.36.0 \
  /nix/store/gcwa2rh3skdvfa4h8whfg3fyx1g3cyv9-ffmpeg-normalize-1.36.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-462832-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9nadvpk7a222wn7y08amd98ykc8w44hr-ffmpeg-normalize-1.36.0 \
  /nix/store/1dhzlfyv82h7nlbd4y6grwfprmfy16dy-ffmpeg-normalize-1.36.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-462832-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gfichlbhivh707in7zy1ic191iwbpnm8-ffmpeg-normalize-1.36.0 \
  /nix/store/knmlx49vyfni7k34b3av55qvjbki6c31-ffmpeg-normalize-1.36.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ffmpeg-normalize
- ffmpeg-normalize.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ffmpeg-normalize
- ffmpeg-normalize.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ffmpeg-normalize
- ffmpeg-normalize.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ffmpeg-normalize
- ffmpeg-normalize.dist
