From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sfrbox-api: 0.1.0 -> 0.1.1
Date: Sun, 29 Mar 2026 02:14:36 +0000
Message-ID: <504422.c4149243398@nixpkgs.nixlore.dev>
In-Reply-To: <504422@nixpkgs.nixlore.dev>
References: <504422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504422#issuecomment-4149243398
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504422`
Commit: [`1e214fc86855b73b864b51ba3fff6618f9c43bae`](https://github.com/NixOS/nixpkgs/commit/1e214fc86855b73b864b51ba3fff6618f9c43bae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e214fc86855b73b864b51ba3fff6618f9c43bae..pull/504422/head))
Merge: [`07ee9d5838a3b11160179614ab856dbe4f29c605`](https://github.com/NixOS/nixpkgs/commit/07ee9d5838a3b11160179614ab856dbe4f29c605)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23699230868

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504422-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fjdz2sq4zwg94fy33d11p93hfwzsg8ag-python3.13-sfrbox-api-0.1.1 \
  /nix/store/vjgm1p1jf47nn4z5qp0lscr3qyq5l5h3-python3.13-sfrbox-api-0.1.1-dist \
  /nix/store/3p4d0vbcg3y8hygxnl4dc6jv992mpqip-python3.14-sfrbox-api-0.1.1 \
  /nix/store/z8im2i16gp9qfyl7xj7nzywriwdmwcq0-python3.14-sfrbox-api-0.1.1-dist \
  /nix/store/dhxzbflhxwi7rnlcn8914x41v8saqljn-homeassistant-test-sfr_box-2026.3.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504422-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/161whcpbqiyzi61y4x5s7wavsipfgs83-python3.13-sfrbox-api-0.1.1 \
  /nix/store/24cqpdw3fp76lc47g02yras806452afm-python3.13-sfrbox-api-0.1.1-dist \
  /nix/store/317mbzl4csf3zbhi03sywdpvwgfjh56r-python3.14-sfrbox-api-0.1.1 \
  /nix/store/0cq2kw88w0l531mrh0il7rc12qvsq3l5-python3.14-sfrbox-api-0.1.1-dist \
  /nix/store/p2lbhxrh2n6q2zbmpqmjv0n8hibsvgdf-homeassistant-test-sfr_box-2026.3.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504422-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pc3y8sj3x98n3g2mkwd4dfllp1az48zb-python3.13-sfrbox-api-0.1.1 \
  /nix/store/aw0bh6ijzyp515dv5ynb99psnjq5hgxl-python3.13-sfrbox-api-0.1.1-dist \
  /nix/store/ifssz7kmmyjax49npig00jl24v908agw-python3.14-sfrbox-api-0.1.1 \
  /nix/store/i0lgn23h0mx3w67a01hqmcqky666p4dw-python3.14-sfrbox-api-0.1.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.sfrbox-api
- python313Packages.sfrbox-api.dist
- python314Packages.sfrbox-api
- python314Packages.sfrbox-api.dist
- tests.home-assistant-component-tests.sfr_box

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.sfrbox-api
- python313Packages.sfrbox-api.dist
- python314Packages.sfrbox-api
- python314Packages.sfrbox-api.dist
- tests.home-assistant-component-tests.sfr_box

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.sfrbox-api
- python313Packages.sfrbox-api.dist
- python314Packages.sfrbox-api
- python314Packages.sfrbox-api.dist
