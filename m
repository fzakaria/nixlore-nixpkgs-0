From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] google-chrome: 146.0.7680.80 -> 146.0.7680.153
Date: Wed, 18 Mar 2026 23:08:26 +0000
Message-ID: <501165.c4086172069@nixpkgs.nixlore.dev>
In-Reply-To: <501165@nixpkgs.nixlore.dev>
References: <501165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501165#issuecomment-4086172069
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501165`
Commit: [`9f3c59c95193572241ba19133bbad7256f09a7e9`](https://github.com/NixOS/nixpkgs/commit/9f3c59c95193572241ba19133bbad7256f09a7e9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9f3c59c95193572241ba19133bbad7256f09a7e9..pull/501165/head))
Merge: [`98efea7b2cb7e660350ccc19fc020b821e02e1a0`](https://github.com/NixOS/nixpkgs/commit/98efea7b2cb7e660350ccc19fc020b821e02e1a0)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23271290585

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501165-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2md38jpiicw64pngxqifiw8casjvmk0h-google-chrome-146.0.7680.153 \
  /nix/store/h89nn2pz9rgz50nxmw45swr1lljkl895-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501165-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vvvzcvj9pglj0rhnwh35xyf628cb1zyy-google-chrome-146.0.7680.154 \
  /nix/store/s8qwiwg0hfq7rcj3bjz7p25jm4l2xhci-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501165-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2063q173caz53w2h80j03mf7xgz5z514-google-chrome-146.0.7680.154 \
  /nix/store/6nsn2zdzn1ly5dnkmy3ckdahdkasnx67-netflix-via-google-chrome
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix
