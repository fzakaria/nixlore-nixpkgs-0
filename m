From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrive: 2.5.9 -> 2.5.10
Date: Sun, 01 Feb 2026 18:49:35 +0000
Message-ID: <485324.c3831749841@nixpkgs.nixlore.dev>
In-Reply-To: <485324@nixpkgs.nixlore.dev>
References: <485324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485324#issuecomment-3831749841
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485324`
Commit: [`5ec1decedfd2e2582a2a462ebc003e8afc30a9db`](https://github.com/NixOS/nixpkgs/commit/5ec1decedfd2e2582a2a462ebc003e8afc30a9db) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ec1decedfd2e2582a2a462ebc003e8afc30a9db..pull/485324/head))
Merge: [`46b55064ad91d2189f1d11c36e851ccf38a33cbf`](https://github.com/NixOS/nixpkgs/commit/46b55064ad91d2189f1d11c36e851ccf38a33cbf)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21568228565

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485324-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/806g9c08h522zwq10l7j7alg8byirj3x-onedrive-2.5.10 \
  /nix/store/i7zv9pha1ackiqh8lh7nqgryjnf7xj02-onedrive-2.5.10-doc \
  /nix/store/jxh1lg19bjw7zwd5zya0sc3wgg4a3i0l-onedrive-2.5.10-man \
  /nix/store/5l12lhjs5wjnhashcmhp16ibvdsw9yij-onedrivegui-1.3.0 \
  /nix/store/8swialjll218pvisr6bzyzr5qn7w3vkb-onedrivegui-1.3.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485324-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/d2l0w1d05a7zxy8k0pvp7qbl7jkwg6r0-onedrive-2.5.10 \
  /nix/store/xpfbm2vshng56088hh9p2swmx6yp2cxv-onedrive-2.5.10-doc \
  /nix/store/lzyfk46cw714csq1sjhwj2zpds6y9d0d-onedrive-2.5.10-man \
  /nix/store/1nirzj3bncyp6jm01x4fbdac3gf94x5v-onedrivegui-1.3.0 \
  /nix/store/hvmzlzj7dhsfxkpra8bg81amj9wsgy38-onedrivegui-1.3.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- onedrive
- onedrive.doc
- onedrive.man
- onedrivegui
- onedrivegui.dist

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- onedrive
- onedrive.doc
- onedrive.man
- onedrivegui
- onedrivegui.dist

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
