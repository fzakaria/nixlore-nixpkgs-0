From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshcentral: make reproducible
Date: Mon, 22 Dec 2025 04:47:52 +0000
Message-ID: <473046.c3680423109@nixpkgs.nixlore.dev>
In-Reply-To: <473046@nixpkgs.nixlore.dev>
References: <473046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473046#issuecomment-3680423109
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473046`
Commit: [`232fe85fd401250e480f5781cea407fc38061ca2`](https://github.com/NixOS/nixpkgs/commit/232fe85fd401250e480f5781cea407fc38061ca2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/232fe85fd401250e480f5781cea407fc38061ca2..pull/473046/head))
Merge: [`2106bfb84a14d4443e1fdf1d68e09714c6ba93dc`](https://github.com/NixOS/nixpkgs/commit/2106bfb84a14d4443e1fdf1d68e09714c6ba93dc)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20420621053

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473046-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xp0vbiq4i5k0a8dr95vgj335f9ny08pm-meshcentral-1.1.54
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473046-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xkdr4vv247q3qxs60nxlbzksx1g4g4sq-meshcentral-1.1.54
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473046-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/x1gqalmvf5idjycil6nbfnwd2yy0angp-meshcentral-1.1.54
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473046-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a4kz213zi2c8clr99034mmjcmwd4yaxm-meshcentral-1.1.54
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- meshcentral

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- meshcentral

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- meshcentral

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- meshcentral
