From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] fira: correct references from 'bboxtype' to 'carrois'
Date: Tue, 16 Dec 2025 00:36:35 +0000
Message-ID: <471201.c3658184254@nixpkgs.nixlore.dev>
In-Reply-To: <471201@nixpkgs.nixlore.dev>
References: <471201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471201#issuecomment-3658184254
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471201`
Commit: [`cccc04f4903c3e36d47b8a5e16c0641d950ef884`](https://github.com/NixOS/nixpkgs/commit/cccc04f4903c3e36d47b8a5e16c0641d950ef884) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cccc04f4903c3e36d47b8a5e16c0641d950ef884..pull/471201/head))
Merge: [`b9520d8fc5e172e9e08c2a4c466d8689932aebfb`](https://github.com/NixOS/nixpkgs/commit/b9520d8fc5e172e9e08c2a4c466d8689932aebfb)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20252260834

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471201-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lazqiyayg4ws0gl8n5j4a2ci98k80yny-fira-go-1.001 \
  /nix/store/j95k1i42gxfdpyfspkipb30fjk9ky01n-fira-sans-4.301 \
  /nix/store/53fnz8ka1aclifx8669ggcwg9l79qhg6-fira-4.301
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471201-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rm8lw4nsiqijvhr796v8axxcs42sz21n-fira-4.301 \
  /nix/store/l98114fkxq54q3j25dyz62bfz16vlvn7-fira-go-1.001 \
  /nix/store/s8jbmkf69xvgc4flqnpwfqns6yg19l33-fira-sans-4.301
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471201-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xkyp6xq76j0k22mn0avyl6jwzg3dlaw8-fira-go-1.001 \
  /nix/store/ck6v3zpr8xqalj093cancxv2ngwlhgp7-fira-sans-4.301 \
  /nix/store/divawwqjic0ly6ywkyhcfn3sv0nbc0id-fira-4.301
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471201-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/aj83shrsxmin301six0b91nk0zj7kdsk-fira-4.301 \
  /nix/store/7hkpnlpm38cwdm15wnblayy9vrawpab6-fira-go-1.001 \
  /nix/store/dd9h34kw09h9akln6bbpahnmhkb10b8k-fira-sans-4.301
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- fira
- fira-go
- fira-sans

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- fira
- fira-go
- fira-sans

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- fira
- fira-go
- fira-sans

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- fira
- fira-go
- fira-sans
