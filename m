From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 143.0.7499.146 -> 143.0.7499.169
Date: Thu, 18 Dec 2025 22:35:00 +0000
Message-ID: <472189.c3672530128@nixpkgs.nixlore.dev>
In-Reply-To: <472189@nixpkgs.nixlore.dev>
References: <472189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472189#issuecomment-3672530128
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472189`
Commit: [`d610bd9d3e2a0d8c86c83056117cb301792a39a1`](https://github.com/NixOS/nixpkgs/commit/d610bd9d3e2a0d8c86c83056117cb301792a39a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d610bd9d3e2a0d8c86c83056117cb301792a39a1..pull/472189/head))
Merge: [`b331ef536718a4780ef96c22d75ebd83ea2977d9`](https://github.com/NixOS/nixpkgs/commit/b331ef536718a4780ef96c22d75ebd83ea2977d9)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20353282272

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472189-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/k9xr3lvi3r6xhyx6mrmrap41nqldrfdq-google-chrome-143.0.7499.169 \
  /nix/store/qlsmkmk36d7zkxn1z72l0k14g42ifql6-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472189-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/775qc4gc9sl8pxa71vm5hdk36ygq2lib-google-chrome-143.0.7499.170 \
  /nix/store/0nhmj167735vqqhdfcly30qn4r531i1q-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472189-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qsfzsi3fh95x4p7fhd2adm059hr91nrk-google-chrome-143.0.7499.170 \
  /nix/store/9z3b7pagimyn6qnr4llpawmzdb1vgrad-netflix-via-google-chrome
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix
