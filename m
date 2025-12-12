From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-linguist: use dependency nokogiri with patched libxml2
Date: Fri, 12 Dec 2025 03:54:31 +0000
Message-ID: <467322.c3644796497@nixpkgs.nixlore.dev>
In-Reply-To: <467322@nixpkgs.nixlore.dev>
References: <467322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467322#issuecomment-3644796497
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467322`
Commit: [`cdc2be189fb966988a6a250c6815d6373eb7ea82`](https://github.com/NixOS/nixpkgs/commit/cdc2be189fb966988a6a250c6815d6373eb7ea82) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cdc2be189fb966988a6a250c6815d6373eb7ea82..pull/467322/head))
Merge: [`8e886d150ba6a4d052cb232cf967c84c4fc19bdc`](https://github.com/NixOS/nixpkgs/commit/8e886d150ba6a4d052cb232cf967c84c4fc19bdc)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20155527724

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467322-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6j8z4lvsrim9mmps4hakl1h79lqdgajr-github-linguist-9.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467322-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/705fwp0mvwmjax2zgxc8ldkskdaji3fv-github-linguist-9.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467322-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/32ll9xmiqxbi3g3nxp72z4d0nwk4c967-github-linguist-9.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467322-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kp49rb6qbd485sl9lr4zlprbr4h2p31q-github-linguist-9.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- github-linguist

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- github-linguist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- github-linguist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- github-linguist
