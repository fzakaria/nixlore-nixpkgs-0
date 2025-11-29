From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-25.05] eslint: 9.20.0 -> 9.39.1
Date: Sat, 29 Nov 2025 15:27:29 +0000
Message-ID: <465969.c3591751323@nixpkgs.nixlore.dev>
In-Reply-To: <465969@nixpkgs.nixlore.dev>
References: <465969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465969#issuecomment-3591751323
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465969`
Commit: [`f545a46376854bee269f09501661c0f925970be6`](https://github.com/NixOS/nixpkgs/commit/f545a46376854bee269f09501661c0f925970be6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f545a46376854bee269f09501661c0f925970be6..pull/465969/head))
Merge: [`b1ac8be62eca8240256b5f241f9d7e87fb427f94`](https://github.com/NixOS/nixpkgs/commit/b1ac8be62eca8240256b5f241f9d7e87fb427f94)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19785733649

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465969-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xvv16grw5zcmrrr3809n3blmvxx55kzv-eslint-9.39.1 \
  /nix/store/9s6j0b475v0z7kwn6cmy293pvkqjl910-vscode-extension-dbaeumer-vscode-eslint-3.0.13 \
  /nix/store/5bvlybs0qxz78i69vhgcfp08h661hcm7-vscode-langservers-extracted-4.10.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465969-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5iyrrypxl54m95wzqg2dyy7blfpwmvhw-eslint-9.39.1 \
  /nix/store/8mv8iajm2fv440l0qz842qmp4hnr2gwy-vscode-extension-dbaeumer-vscode-eslint-3.0.13 \
  /nix/store/ljncp6c4svzg90gd40n8jx856m72jrmy-vscode-langservers-extracted-4.10.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465969-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/caslgmdar0s18byqa8svn0r5vvmg7xfq-eslint-9.39.1 \
  /nix/store/5nb35higpjdy0aalsm63yvngjh648a7l-vscode-extension-dbaeumer-vscode-eslint-3.0.13 \
  /nix/store/3lgnizhyqq4x586g4wfajl5q4b0x1k3n-vscode-langservers-extracted-4.10.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465969-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lm4zazsvz8xic7bfish6ahhqhqni8rdx-eslint-9.39.1 \
  /nix/store/hr2fd5ypl1yq13azs3s5hi2r1qvj1ixj-vscode-extension-dbaeumer-vscode-eslint-3.0.13 \
  /nix/store/r52wyx1bwwrgnhm89i4jsc0s9jjp9q0v-vscode-langservers-extracted-4.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- eslint
- vscode-extensions.dbaeumer.vscode-eslint
- vscode-langservers-extracted

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- eslint
- vscode-extensions.dbaeumer.vscode-eslint
- vscode-langservers-extracted

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- eslint
- vscode-extensions.dbaeumer.vscode-eslint
- vscode-langservers-extracted

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- eslint
- vscode-extensions.dbaeumer.vscode-eslint
- vscode-langservers-extracted
