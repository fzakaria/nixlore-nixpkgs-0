From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tsx: modernize, 4.19.3 -> 4.21.0, add self as maintainer
Date: Sun, 18 Jan 2026 20:17:36 +0000
Message-ID: <458471.c3765702886@nixpkgs.nixlore.dev>
In-Reply-To: <458471@nixpkgs.nixlore.dev>
References: <458471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458471#issuecomment-3765702886
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458471`
Commit: [`8db56aee4d058df2fd6b9f0146d319d070074743`](https://github.com/NixOS/nixpkgs/commit/8db56aee4d058df2fd6b9f0146d319d070074743) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8db56aee4d058df2fd6b9f0146d319d070074743..pull/458471/head))
Merge: [`b242c7523b7c225503ed68a9075a79e479dc1757`](https://github.com/NixOS/nixpkgs/commit/b242c7523b7c225503ed68a9075a79e479dc1757)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21117542096

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458471-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wxgj0lvr0pzwfarayizhx69dvkbjm6mf-tsx-4.21.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458471-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bq566134lzzhpf046ii8n3ajyqxny02m-tsx-4.21.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458471-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ffjj861a5r8cgms87f4kp4w7szk6cjj0-tsx-4.21.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458471-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jngm1kbhica59smsv3smiq1zsm19qk0k-tsx-4.21.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tsx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tsx

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tsx

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tsx
