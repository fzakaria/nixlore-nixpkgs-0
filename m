From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxfmt: 0.68.0 -> 0.75.0
Date: Tue, 03 Nov 2026 13:28:41 +0000
Message-ID: <566826.c6605091105@nixpkgs.nixlore.dev>
In-Reply-To: <566826@nixpkgs.nixlore.dev>
References: <566826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566826#issuecomment-6605091105
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 566826`
Commit: [`0759b896e96c02df4dc583e79bda886d27804734`](https://github.com/NixOS/nixpkgs/commit/0759b896e96c02df4dc583e79bda886d27804734) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0759b896e96c02df4dc583e79bda886d27804734..pull/566826/head))
Merge: [`5055e4da63005a096d08a32025d80566ca13fe7c`](https://github.com/NixOS/nixpkgs/commit/5055e4da63005a096d08a32025d80566ca13fe7c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41642197220/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qnpz9s22b14xnx1n7daglv55lpn780id-oxfmt-0.75.0 \
  /nix/store/sd2qdxghpdbjaihgbkkyg5dkz5c2k17c-vscode-extension-oxc-oxc-vscode-1.64.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j5kfig3gma477b70ndfpflgrd4z8r2g9-vscode-extension-oxc-oxc-vscode-1.64.1 \
  /nix/store/adhky5kaf4b4fnsw20yyqv71fjkrm8hc-oxfmt-0.75.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d75crwzpg1hawaxp96v35hlf63iw7lbm-vscode-extension-oxc-oxc-vscode-1.64.1 \
  /nix/store/dljiv97m0wnqhpm0b8hw1r1kyn8ra219-oxfmt-0.75.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- oxfmt
- vscode-extensions.oxc.oxc-vscode

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- oxfmt
- vscode-extensions.oxc.oxc-vscode

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- oxfmt
- vscode-extensions.oxc.oxc-vscode
