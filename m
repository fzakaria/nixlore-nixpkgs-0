From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-mgmt-appcontainers: 4.0.0 -> 5.1.0
Date: Fri, 23 Oct 2026 19:37:54 +0000
Message-ID: <541387.c6373211218@nixpkgs.nixlore.dev>
In-Reply-To: <541387@nixpkgs.nixlore.dev>
References: <541387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541387#issuecomment-6373211218
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 541387`
Commit: [`4ca9d1c467b28c80207aa3bd92c65fda7c50764e`](https://github.com/NixOS/nixpkgs/commit/4ca9d1c467b28c80207aa3bd92c65fda7c50764e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4ca9d1c467b28c80207aa3bd92c65fda7c50764e..pull/541387/head))
Merge: [`800a0f952566635ebb4dd445c6f812db7c15e1f1`](https://github.com/NixOS/nixpkgs/commit/800a0f952566635ebb4dd445c6f812db7c15e1f1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40011086796/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ghldq0lxf20xlhgh900iwizw0ph997a6-python3.14-azure-mgmt-appcontainers-5.1.0 \
  /nix/store/0bxhyvxwzj85k4cqnf7hs8s9dqyj2x1k-python3.13-azure-mgmt-appcontainers-5.1.0 \
  /nix/store/z5hm8blm1chx7w454pq4acsz2f39mw1f-python3.13-azure-mgmt-appcontainers-5.1.0-dist \
  /nix/store/i02yr50js1cpyh4c7d1zm4gvih204mb7-python3.14-azure-mgmt-appcontainers-5.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hpalvwjd36an4r6f6dksh3rhb1gkv7j3-python3.13-azure-mgmt-appcontainers-5.1.0 \
  /nix/store/kz235mfax71njz6a6zhk8vm4d0pdhcir-python3.13-azure-mgmt-appcontainers-5.1.0-dist \
  /nix/store/s8w69klzqynirz2jqjf1jw8wjcc9b283-python3.14-azure-mgmt-appcontainers-5.1.0 \
  /nix/store/6q2vf5rcz6gpqvhq1iipf28wpqvppvw0-python3.14-azure-mgmt-appcontainers-5.1.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ldzi7yqaajxxqflgrhnh3g44y040xddj-python3.13-azure-mgmt-appcontainers-5.1.0-dist \
  /nix/store/d0bkf8j8s1k4chab1b9mhpsrm8w6zh4y-python3.14-azure-mgmt-appcontainers-5.1.0-dist \
  /nix/store/imqvzxwwrd7majs6zr8v1wr335g2c57i-python3.13-azure-mgmt-appcontainers-5.1.0 \
  /nix/store/bvc81j2cj4jkhhn09jhy3hgd83div0f4-python3.14-azure-mgmt-appcontainers-5.1.0
```
---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- aks-mcp-server
- azure-cli
- azure-mcp
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 2 packages built:

- python314Packages.azure-mgmt-appcontainers
- python313Packages.azure-mgmt-appcontainers

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- aks-mcp-server
- azure-cli
- azure-mcp

  :white_check_mark: 2 packages built:

- python314Packages.azure-mgmt-appcontainers
- python313Packages.azure-mgmt-appcontainers

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 4 packages marked as broken and skipped:

- aks-mcp-server
- azure-cli
- azure-mcp
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 2 packages built:

- python313Packages.azure-mgmt-appcontainers
- python314Packages.azure-mgmt-appcontainers
