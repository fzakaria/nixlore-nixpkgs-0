From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquidwar: set std=gnu17 to fix build with gcc15
Date: Sun, 04 Jan 2026 18:16:26 +0000
Message-ID: <476731.c3708307158@nixpkgs.nixlore.dev>
In-Reply-To: <476731@nixpkgs.nixlore.dev>
References: <476731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476731#issuecomment-3708307158
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476731`
Commit: [`b39b63aaa7dc6c9b851fc4c3c1f2a293e8748987`](https://github.com/NixOS/nixpkgs/commit/b39b63aaa7dc6c9b851fc4c3c1f2a293e8748987) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b39b63aaa7dc6c9b851fc4c3c1f2a293e8748987..pull/476731/head))
Merge: [`11696100822d2b0544a694e72f3a0d39211e32bb`](https://github.com/NixOS/nixpkgs/commit/11696100822d2b0544a694e72f3a0d39211e32bb)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20696938713

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476731-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bvvykdpbxj36bvs62lfa9y2ypblir75c-liquidwar6-0.6.3902
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476731-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zmg7fxxvgjywkf33jk2y5qbyijd7a4n2-liquidwar6-0.6.3902
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- liquidwar

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- liquidwar
