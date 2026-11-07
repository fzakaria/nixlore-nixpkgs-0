From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeciv: 3.2.6 -> 3.2.7
Date: Sat, 07 Nov 2026 07:26:07 +0000
Message-ID: <583865.c6703900265@nixpkgs.nixlore.dev>
In-Reply-To: <583865@nixpkgs.nixlore.dev>
References: <583865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583865#issuecomment-6703900265
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 583865`
Commit: [`56f7dab876e3e4546e463bc974111ee34b0aa643`](https://github.com/NixOS/nixpkgs/commit/56f7dab876e3e4546e463bc974111ee34b0aa643) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/56f7dab876e3e4546e463bc974111ee34b0aa643..pull/583865/head))
Merge: [`cc4d30ce8492253095b3eb63b81d14455e15c8ce`](https://github.com/NixOS/nixpkgs/commit/cc4d30ce8492253095b3eb63b81d14455e15c8ce)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42350580903/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hmrx2hisklfqx05zsqw8qqwz2h09y8k3-freeciv-3.2.7 \
  /nix/store/5fsv0d4nis3v28fs87n1k7v4kmsic0cd-freeciv-3.2.7 \
  /nix/store/07f9z293z9y2hhmajk94gd8sxfw1yniq-freeciv-3.2.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hhp2wnlalhyg0083mjy8r22w62f92dra-freeciv-3.2.7 \
  /nix/store/46jjjc5h4yjgbqvp6jrwwf1l7b234hl0-freeciv-3.2.7 \
  /nix/store/n39z99cbz29sspxjyknp9cqc1fkhhb7y-freeciv-3.2.7
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- freeciv (freeciv_gtk)
- freeciv_qt
- freeciv_sdl2

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- freeciv_qt
- freeciv (freeciv_gtk)
- freeciv_sdl2
