From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-mgmt-synapse: 2.1.0b5 -> 2.0.0
Date: Fri, 23 Oct 2026 12:33:32 +0000
Message-ID: <551552.c6364969792@nixpkgs.nixlore.dev>
In-Reply-To: <551552@nixpkgs.nixlore.dev>
References: <551552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551552#issuecomment-6364969792
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 551552`
Commit: [`cc086e7a0cf32eaaeb508248958cffd230c5a0b3`](https://github.com/NixOS/nixpkgs/commit/cc086e7a0cf32eaaeb508248958cffd230c5a0b3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc086e7a0cf32eaaeb508248958cffd230c5a0b3..pull/551552/head))
Merge: [`fc525994d34bf724c505ff8f75de9c2db425dade`](https://github.com/NixOS/nixpkgs/commit/fc525994d34bf724c505ff8f75de9c2db425dade)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39953607659/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0jqbc2nd6xag3vrkygn05c251hisdq4b-python3.13-azure-mgmt-synapse-2.0.0 \
  /nix/store/qvwpa106qwxmczrjiqv6saa7vr364cir-python3.14-azure-mgmt-synapse-2.0.0-dist \
  /nix/store/qr82arfm7k9y54qvri9gnami4i2q8bqs-python3.14-azure-mgmt-synapse-2.0.0 \
  /nix/store/nnhiylcg4jcddknm9wlz7nnp116z2vy0-python3.13-azure-mgmt-synapse-2.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qhfpcb159h1am5m4krbqh88vj1bly9gs-python3.14-azure-mgmt-synapse-2.0.0 \
  /nix/store/6lgy7difxzk79arpacxqmacvpi4wkvwp-python3.13-azure-mgmt-synapse-2.0.0 \
  /nix/store/dcicf49zs6l7xh4kpb9kykbvhawv9zfi-python3.14-azure-mgmt-synapse-2.0.0-dist \
  /nix/store/1zm2n8yhhkc71zcwrryamcyv1l73gj0q-python3.13-azure-mgmt-synapse-2.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6lpgglilx7ikhfhysf6shgxnbx9xxr98-python3.13-azure-mgmt-synapse-2.0.0-dist \
  /nix/store/d6r2pkrgf666xbkjzlw4ji1apn37i55k-python3.13-azure-mgmt-synapse-2.0.0 \
  /nix/store/4z7x68vaxibjpkp32pas7z2g4xcwp89v-python3.14-azure-mgmt-synapse-2.0.0-dist \
  /nix/store/ng4zsf7wywkvaq3mx6gnaqnsmcg7yy6f-python3.14-azure-mgmt-synapse-2.0.0
```
---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- azure-cli
- aks-mcp-server
- azure-mcp
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 2 packages built:

- python314Packages.azure-mgmt-synapse
- python313Packages.azure-mgmt-synapse

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- azure-mcp
- aks-mcp-server
- azure-cli

  :white_check_mark: 2 packages built:

- python314Packages.azure-mgmt-synapse
- python313Packages.azure-mgmt-synapse

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 4 packages marked as broken and skipped:

- aks-mcp-server
- azure-cli
- azure-mcp
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 2 packages built:

- python313Packages.azure-mgmt-synapse
- python314Packages.azure-mgmt-synapse
