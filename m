From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] node-red: 4.1.1 -> 4.1.2
Date: Sat, 20 Dec 2025 22:49:06 +0000
Message-ID: <472750.c3678182205@nixpkgs.nixlore.dev>
In-Reply-To: <472750@nixpkgs.nixlore.dev>
References: <472750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472750#issuecomment-3678182205
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472750`
Commit: [`37b82fedb0bd5af0e2a7254a8186d8ea71c80c43`](https://github.com/NixOS/nixpkgs/commit/37b82fedb0bd5af0e2a7254a8186d8ea71c80c43) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/37b82fedb0bd5af0e2a7254a8186d8ea71c80c43..pull/472750/head))
Merge: [`b96679336f67769bd4751255aa5943d0b19de1df`](https://github.com/NixOS/nixpkgs/commit/b96679336f67769bd4751255aa5943d0b19de1df)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20401022353

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472750-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/r4qpi2rxkdrwphyrj9x905j9wxn11shh-node-red-4.1.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472750-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vkq8xxasq9drayg6ck1lmjz30zgiw1ix-node-red-4.1.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472750-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nny71s2vvnsviij7vvrqavqrgk9fshdi-node-red-4.1.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472750-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9y7ybbbn8rqgzwhg0a2q6cgicxinjs4g-node-red-4.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- node-red

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- node-red

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- node-red

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- node-red
