From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilo: unbreak
Date: Sun, 26 Apr 2026 19:58:45 +0000
Message-ID: <513515.c4322877365@nixpkgs.nixlore.dev>
In-Reply-To: <513515@nixpkgs.nixlore.dev>
References: <513515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513515#issuecomment-4322877365
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513515`
Commit: [`e349edf3f0f4b3e4328ddfa249d0c7631b5e8e51`](https://github.com/NixOS/nixpkgs/commit/e349edf3f0f4b3e4328ddfa249d0c7631b5e8e51) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e349edf3f0f4b3e4328ddfa249d0c7631b5e8e51..pull/513515/head))
Merge: [`b89c97db3d5a9b10ef974299ce828f0b84b64ea6`](https://github.com/NixOS/nixpkgs/commit/b89c97db3d5a9b10ef974299ce828f0b84b64ea6)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24965666247

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513515-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/c635l7kz2s3bikamyfhckkvik88rmix3-lilo-24.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513515-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/i15g2f4hrcr0svf5iwfmn5jknwdb8rcw-lilo-24.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lilo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lilo
