From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 146.0.7680.177 -> 147.0.7727.55
Date: Tue, 07 Apr 2026 23:23:33 +0000
Message-ID: <507752.c4202776050@nixpkgs.nixlore.dev>
In-Reply-To: <507752@nixpkgs.nixlore.dev>
References: <507752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507752#issuecomment-4202776050
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507752`
Commit: [`3dc6f26495e726720e79ec5a7ed17da33f70f7c7`](https://github.com/NixOS/nixpkgs/commit/3dc6f26495e726720e79ec5a7ed17da33f70f7c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3dc6f26495e726720e79ec5a7ed17da33f70f7c7..pull/507752/head))
Merge: [`579ae1d60f1f8dcc35ee12751996510f6a2a8075`](https://github.com/NixOS/nixpkgs/commit/579ae1d60f1f8dcc35ee12751996510f6a2a8075)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24109097934

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-507752-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ri962g9lc1p0hninwrr8z4yv9w9vwcap-google-chrome-147.0.7727.55 \
  /nix/store/8a7lx68vpqcn66x6ns9s7pirh35gx7zx-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-507752-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lxsf72q0pl61r5sq58n603p86icbd5mq-google-chrome-147.0.7727.56 \
  /nix/store/kl5316mzabphni8qad8a4yiwbxkabwqy-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-507752-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/08x06ckh6ly49c5a1sv41b406wv69zld-google-chrome-147.0.7727.56 \
  /nix/store/i89dhyb8ibw1kvdjzfh7hlqf19z2gz8z-netflix-via-google-chrome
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
