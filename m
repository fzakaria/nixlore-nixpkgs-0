From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3packages.braintree: 4.41.0 -> 4.43.0
Date: Mon, 25 May 2026 02:37:04 +0000
Message-ID: <523837.c4531088978@nixpkgs.nixlore.dev>
In-Reply-To: <523837@nixpkgs.nixlore.dev>
References: <523837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523837#issuecomment-4531088978
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523837`
Commit: [`bbde42c80f11e0f6bfb2c3a6ec9757960b394331`](https://github.com/NixOS/nixpkgs/commit/bbde42c80f11e0f6bfb2c3a6ec9757960b394331) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bbde42c80f11e0f6bfb2c3a6ec9757960b394331..pull/523837/head))
Merge: [`d8f5bf7433b3aa399c3e2177cb480af2cb78fe65`](https://github.com/NixOS/nixpkgs/commit/d8f5bf7433b3aa399c3e2177cb480af2cb78fe65)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/26380057224

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523837-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qabn6jnn6sl1ayaiz5425ywclq2km9bp-python3.13-braintree-4.43.0 \
  /nix/store/m5vmy6jyil0sp6d9k2f7v0g8dghcrj2w-python3.13-braintree-4.43.0-dist \
  /nix/store/vcqsj81x28i8pky5qqkiixbjg9p7d336-python3.14-braintree-4.43.0 \
  /nix/store/yh1378ikdv0q9sin36s0mrlwrdrnlyhw-python3.14-braintree-4.43.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523837-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/00px6apvr5qhg43jygxbx6k0115qj86s-python3.13-braintree-4.43.0 \
  /nix/store/ffxbhg6343d1d56qa2wgazbvj0a6kjph-python3.13-braintree-4.43.0-dist \
  /nix/store/3pg1ryhndn0vb5gis2zr65s8lrx5f602-python3.14-braintree-4.43.0 \
  /nix/store/ixssmgs3hbx3id3iqqk1ixy13w7bqnwn-python3.14-braintree-4.43.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523837-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6ia31bpdv897rb4p0ymcvqiy1b2ylvdb-python3.13-braintree-4.43.0 \
  /nix/store/mjfm74krbzf64a3jdczmx230vgw583qj-python3.13-braintree-4.43.0-dist \
  /nix/store/yhrh6r0rh8w77v2ymfp9ijh53wrk49im-python3.14-braintree-4.43.0 \
  /nix/store/7qpkqskqd044qjpxj9cw3pbn0ijsrn02-python3.14-braintree-4.43.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523837-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zjbkxi7k9qm5bm9467176sbq5398my0m-python3.13-braintree-4.43.0 \
  /nix/store/29794aa4kn13ssvcr2n6mykj1s8bc9nw-python3.13-braintree-4.43.0-dist \
  /nix/store/hz31z518xv3ma4c361c710grgi02gfj4-python3.14-braintree-4.43.0 \
  /nix/store/0vsbh2a6gp2ddzbr7znl4jxw8hbnwlag-python3.14-braintree-4.43.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.braintree
- python314Packages.braintree

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.braintree
- python314Packages.braintree

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.braintree
- python314Packages.braintree

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.braintree
- python314Packages.braintree
