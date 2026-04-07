From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] google-chrome: 146.0.7680.177 -> 147.0.7727.55
Date: Tue, 07 Apr 2026 23:38:49 +0000
Message-ID: <507756.c4202835871@nixpkgs.nixlore.dev>
In-Reply-To: <507756@nixpkgs.nixlore.dev>
References: <507756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507756#issuecomment-4202835871
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507756`
Commit: [`e54285e7717e69ce8f0023bcecafcacaee4a12d7`](https://github.com/NixOS/nixpkgs/commit/e54285e7717e69ce8f0023bcecafcacaee4a12d7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e54285e7717e69ce8f0023bcecafcacaee4a12d7..pull/507756/head))
Merge: [`5656d9e9b5eaf6a7dadbbc988fb9ea72eb6affb0`](https://github.com/NixOS/nixpkgs/commit/5656d9e9b5eaf6a7dadbbc988fb9ea72eb6affb0)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24109450780

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-507756-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/krv2rslv9qkfkibi00ihx5k3p5r6d4di-google-chrome-147.0.7727.55 \
  /nix/store/i8ig26ylwa14wbc2q99wdnn4yc9kiaq2-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-507756-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fgjc99bgm47p4j3rpws0xhdl07cfb1lk-google-chrome-147.0.7727.56 \
  /nix/store/7g1kcx0rmpn5xsvplmjiq5wpb7xhicv3-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-507756-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mgasabd6wvy3a5qrmwng7kd3d6azxgcp-google-chrome-147.0.7727.56 \
  /nix/store/3fl1sil5ijkxvcsmj5qcsswy164arc5c-netflix-via-google-chrome
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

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
