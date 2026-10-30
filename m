From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seclists: 2026.1 -> 2026.2
Date: Fri, 30 Oct 2026 09:02:58 +0000
Message-ID: <579588.c6519044114@nixpkgs.nixlore.dev>
In-Reply-To: <579588@nixpkgs.nixlore.dev>
References: <579588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579588#issuecomment-6519044114
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579588`
Commit: [`8b2b328c8271b53cd45d219805e138455820b7b4`](https://github.com/NixOS/nixpkgs/commit/8b2b328c8271b53cd45d219805e138455820b7b4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b2b328c8271b53cd45d219805e138455820b7b4..pull/579588/head))
Merge: [`83e30dd2da66ad0f3e0ab33de083783a06bb0a78`](https://github.com/NixOS/nixpkgs/commit/83e30dd2da66ad0f3e0ab33de083783a06bb0a78)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41029131766/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q4c6grn37z7vr0jjk8pralx123xx3367-rockyou-2026.2 \
  /nix/store/03m56r6kap2vwbbj5bpwmkrl7md74hw1-seclists-2026.2 \
  /nix/store/j4hb4y7rfw69kv3i9x3s18v9fl7k15qv-wordlists-26.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l0x4zsmip39kphqfjfz9y1hfy993lpiw-seclists-2026.2 \
  /nix/store/z2np6l6w3jrxzp8793zac93nd4pjhij6-wordlists-26.11 \
  /nix/store/zjwjicxvabvsh770fnw26kczfbbwc7f4-rockyou-2026.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xqhwhc8ciz7dchs1j1r97qsl8fllfc1k-rockyou-2026.2 \
  /nix/store/w4gsqhdiwzsdxsv4v0y6p8rzixbfa1ll-seclists-2026.2 \
  /nix/store/y5vp1blsphsc1g03l5r3hsmg4njzfkir-wordlists-26.11
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- rockyou
- seclists
- wordlists

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- rockyou
- seclists
- wordlists

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- rockyou
- seclists
- wordlists
