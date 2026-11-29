From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.foam.foam-vscode: 0.47.1 -> 0.51.0
Date: Sun, 29 Nov 2026 00:53:42 +0000
Message-ID: <594660.c7248424989@nixpkgs.nixlore.dev>
In-Reply-To: <594660@nixpkgs.nixlore.dev>
References: <594660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594660#issuecomment-7248424989
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594660`
Commit: [`ab4b9a8b84d66f29f0ffc401caf2c188b78cc65e`](https://github.com/NixOS/nixpkgs/commit/ab4b9a8b84d66f29f0ffc401caf2c188b78cc65e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab4b9a8b84d66f29f0ffc401caf2c188b78cc65e..pull/594660/head))
Merge: [`396935290059f0ed93aae55df03bc54add18e69a`](https://github.com/NixOS/nixpkgs/commit/396935290059f0ed93aae55df03bc54add18e69a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46207610187/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g61gp5i2fq7k3civv4cqhlv2fl5mgzfv-vscode-extension-foam-foam-vscode-0.50.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zn03k077b821n9wk7gdckpl46fkxa6ib-vscode-extension-foam-foam-vscode-0.50.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s7fqvwjsm7i07251xk687kn1z53xf9lv-vscode-extension-foam-foam-vscode-0.50.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.foam.foam-vscode

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.foam.foam-vscode

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.foam.foam-vscode
