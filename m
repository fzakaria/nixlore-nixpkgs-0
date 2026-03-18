From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 146.0.7680.80 -> 146.0.7680.153
Date: Wed, 18 Mar 2026 22:29:17 +0000
Message-ID: <501159.c4085972083@nixpkgs.nixlore.dev>
In-Reply-To: <501159@nixpkgs.nixlore.dev>
References: <501159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501159#issuecomment-4085972083
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501159`
Commit: [`dc3ea43085054a7eb19d5d4b6eec48632fd14ef2`](https://github.com/NixOS/nixpkgs/commit/dc3ea43085054a7eb19d5d4b6eec48632fd14ef2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc3ea43085054a7eb19d5d4b6eec48632fd14ef2..pull/501159/head))
Merge: [`7e4d258c54676f9a76ef3dd5853bb4c53e4d49b8`](https://github.com/NixOS/nixpkgs/commit/7e4d258c54676f9a76ef3dd5853bb4c53e4d49b8)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23269964993

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501159-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nx1259awg6db0dj191q17cxjc7kp2857-google-chrome-146.0.7680.153 \
  /nix/store/k6c07i30jirw853nanc6qvsb5xn3f307-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501159-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wysz4n71y86ygkpdi980wwj9yvhb6r92-google-chrome-146.0.7680.154 \
  /nix/store/30jzf85mwjicrrjvrl3zl39xpcpji2la-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501159-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/l2znbdfncv2cy2k9w1rc5pm7czzwnpad-google-chrome-146.0.7680.154 \
  /nix/store/3p4x67lm8pvdkqrfcg8hkpbinz8gdp97-netflix-via-google-chrome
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
