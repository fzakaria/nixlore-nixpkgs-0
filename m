From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fosrl-newt: mark broken for Darwin; fosrl-{newt,olm}: enable __structuredAttrs
Date: Sat, 25 Apr 2026 00:22:51 +0000
Message-ID: <509882.c4317187990@nixpkgs.nixlore.dev>
In-Reply-To: <509882@nixpkgs.nixlore.dev>
References: <509882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509882#issuecomment-4317187990
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509882`
Commit: [`ee800e745ed3791b8f8f26129bb62eecb966e98e`](https://github.com/NixOS/nixpkgs/commit/ee800e745ed3791b8f8f26129bb62eecb966e98e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee800e745ed3791b8f8f26129bb62eecb966e98e..pull/509882/head))
Merge: [`7abb6c6a0292663e20be17ecef93809c9b6dee9e`](https://github.com/NixOS/nixpkgs/commit/7abb6c6a0292663e20be17ecef93809c9b6dee9e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24917673896

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509882-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6bpqwn47ssigjf5508mj88336l4g2g2g-newt-1.10.4 \
  /nix/store/nwnq0zps3h44nszxg6vigmlwan8php3m-olm-1.4.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509882-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/z3k39yvjbjy5273nasnzlg5m7irjm7nn-newt-1.10.4 \
  /nix/store/pwp2r05bi3zgbjzp74qnz6hlhzdxc1kc-olm-1.4.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509882-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lzf8y1d65ybkrirx6nv9z4bsazgr7662-olm-1.4.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509882-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yx2x11v6qdhd37y427vfb3dk6kniny4s-olm-1.4.4
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- fosrl-newt
- fosrl-olm

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- fosrl-newt
- fosrl-olm

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- fosrl-olm

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- fosrl-olm
