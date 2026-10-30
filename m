From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pekwm: 0.3.2 -> 0.4.1
Date: Fri, 30 Oct 2026 19:37:10 +0000
Message-ID: <460440.c6531897129@nixpkgs.nixlore.dev>
In-Reply-To: <460440@nixpkgs.nixlore.dev>
References: <460440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460440#issuecomment-6531897129
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 460440 --eval local`
Commit: [`d04355f4875ecfc2e8bb3bd942b62892e3b39540`](https://github.com/NixOS/nixpkgs/commit/d04355f4875ecfc2e8bb3bd942b62892e3b39540) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d04355f4875ecfc2e8bb3bd942b62892e3b39540..pull/460440/head))
Merge: [`17a12f0332945e2260bdfc8b80826ebe438b6ebc`](https://github.com/NixOS/nixpkgs/commit/17a12f0332945e2260bdfc8b80826ebe438b6ebc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41115309592/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fimirivrva5k0qf83ddcpz94r0s6076v-pekwm-0.4.1-man \
  /nix/store/3v4ajlgpy7a5wq42w5c1lk8gcrndswyy-pekwm-0.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k2zwlw16fwbahyyzvf2694s2a8i6sqlp-pekwm-0.4.1-man \
  /nix/store/3qci8fg5w8zfdih02pxdhifasanxl09i-pekwm-0.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pekwm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pekwm
