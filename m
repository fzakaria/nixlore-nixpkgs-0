From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxfmt: 0.75.0 -> 0.78.0
Date: Wed, 11 Nov 2026 13:00:16 +0000
Message-ID: <585794.c6796494226@nixpkgs.nixlore.dev>
In-Reply-To: <585794@nixpkgs.nixlore.dev>
References: <585794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585794#issuecomment-6796494226
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585794`
Commit: [`22ab7ba0091933417e47f6017280dd97f35a5bed`](https://github.com/NixOS/nixpkgs/commit/22ab7ba0091933417e47f6017280dd97f35a5bed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22ab7ba0091933417e47f6017280dd97f35a5bed..pull/585794/head))
Merge: [`dc99eeaf64ef52cb87fa8590f1d29996bf6ac9ac`](https://github.com/NixOS/nixpkgs/commit/dc99eeaf64ef52cb87fa8590f1d29996bf6ac9ac)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43023546940/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fbcc72zcn3x71kh2a3jal4y062hl5dvj-oxfmt-0.78.0 \
  /nix/store/825h6iqvwj0xdb8nck572ny6ypllnkzy-vscode-extension-oxc-oxc-vscode-1.64.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9c58ib4cvkq4q85m2i04xk8jvqwa9kw7-vscode-extension-oxc-oxc-vscode-1.64.1 \
  /nix/store/6nvi99giz331b6d8alblvrsyfvnfl0ih-oxfmt-0.78.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bdhaq18bsvql437ma4g599d2z1i2rxx0-vscode-extension-oxc-oxc-vscode-1.64.1 \
  /nix/store/9h0p7mdyp5g4qfq4rww3sa6zsqfd9121-oxfmt-0.78.0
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
