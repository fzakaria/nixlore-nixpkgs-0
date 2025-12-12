From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] github-linguist: use dependency nokogiri with patched libxml2
Date: Fri, 12 Dec 2025 13:51:03 +0000
Message-ID: <470053.c3646564706@nixpkgs.nixlore.dev>
In-Reply-To: <470053@nixpkgs.nixlore.dev>
References: <470053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470053#issuecomment-3646564706
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470053`
Commit: [`d95efe0bb8415136ed44ecc5090434062cb10610`](https://github.com/NixOS/nixpkgs/commit/d95efe0bb8415136ed44ecc5090434062cb10610) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d95efe0bb8415136ed44ecc5090434062cb10610..pull/470053/head))
Merge: [`8e5134d7122f0c62ed098779e9683268052e4d5f`](https://github.com/NixOS/nixpkgs/commit/8e5134d7122f0c62ed098779e9683268052e4d5f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20168708738

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470053-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6j8z4lvsrim9mmps4hakl1h79lqdgajr-github-linguist-9.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470053-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/705fwp0mvwmjax2zgxc8ldkskdaji3fv-github-linguist-9.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470053-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/32ll9xmiqxbi3g3nxp72z4d0nwk4c967-github-linguist-9.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470053-aarch64-darwin \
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
