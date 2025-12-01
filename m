From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] fim-rs: 0.5.0 -> 0.6.1
Date: Mon, 01 Dec 2025 22:45:31 +0000
Message-ID: <466883.c3599279592@nixpkgs.nixlore.dev>
In-Reply-To: <466883@nixpkgs.nixlore.dev>
References: <466883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466883#issuecomment-3599279592
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466883`
Commit: [`3e43a8bd07df03c6bf5afd2140c54cf5282b1268`](https://github.com/NixOS/nixpkgs/commit/3e43a8bd07df03c6bf5afd2140c54cf5282b1268) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e43a8bd07df03c6bf5afd2140c54cf5282b1268..pull/466883/head))
Merge: [`086daeea3cc2eb07cddb84d69f1ece1740035dd1`](https://github.com/NixOS/nixpkgs/commit/086daeea3cc2eb07cddb84d69f1ece1740035dd1)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19839762979

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466883-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ib9zmpgv48d6j26d4q0w9sc28xxzl9dm-fim-rs-0.6.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466883-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/y9rs1p06y7gxcfw94bz3ah3g1g299q06-fim-rs-0.6.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466883-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5w20c6yvy8nzv22kaykdan22xi610ys0-fim-rs-0.6.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466883-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/sm7yn85iqwwnd1fd7rb2mmqqjdbcrl5s-fim-rs-0.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fim-rs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fim-rs

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fim-rs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fim-rs
