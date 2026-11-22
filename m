From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: 0.2026.11.04.08.17.stable_01 -> 0.2026.11.18.08.17.stable_04
Date: Sun, 22 Nov 2026 08:59:26 +0000
Message-ID: <591576.c7076859670@nixpkgs.nixlore.dev>
In-Reply-To: <591576@nixpkgs.nixlore.dev>
References: <591576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591576#issuecomment-7076859670
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591576`
Commit: [`fa34fbd17e2efd4515ef77cec0dad43b1771278f`](https://github.com/NixOS/nixpkgs/commit/fa34fbd17e2efd4515ef77cec0dad43b1771278f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fa34fbd17e2efd4515ef77cec0dad43b1771278f..pull/591576/head))
Merge: [`2365928247f80042a13d01e06a6ca0c53a6a8567`](https://github.com/NixOS/nixpkgs/commit/2365928247f80042a13d01e06a6ca0c53a6a8567)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45004592052/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cmq06980brq6izfmq2n4nj84v2sldxyz-warp-terminal-0.2026.11.18.08.17.stable_04
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6rqjfknsfbzcx0rfkk7glrnx17djwv4g-warp-terminal-0.2026.11.18.08.17.stable_04
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h22dbppfi9z684dbj9bygmvm2l8z95yj-warp-terminal-0.2026.11.18.08.17.stable_04
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- warp-terminal

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- warp-terminal

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- warp-terminal
