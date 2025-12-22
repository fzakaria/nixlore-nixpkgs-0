From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbfio: 20221025 -> 20240414
Date: Mon, 22 Dec 2025 20:06:23 +0000
Message-ID: <473005.c3683982328@nixpkgs.nixlore.dev>
In-Reply-To: <473005@nixpkgs.nixlore.dev>
References: <473005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473005#issuecomment-3683982328
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473005`
Commit: [`191546d2df3f28ce9248827464d4fa7aea5fe7f6`](https://github.com/NixOS/nixpkgs/commit/191546d2df3f28ce9248827464d4fa7aea5fe7f6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/191546d2df3f28ce9248827464d4fa7aea5fe7f6..pull/473005/head))
Merge: [`5b1d20b9aa99a6798f66e89a9170150d2fc625b1`](https://github.com/NixOS/nixpkgs/commit/5b1d20b9aa99a6798f66e89a9170150d2fc625b1)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20442297868

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473005-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mkzskgjc609swm4312w13rpcb2q5arjg-guymager-0.8.13 \
  /nix/store/qadk5ca9m2csb0xq6pn1bbgg298cncqj-libbfio-20240414
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473005-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rhkhh1qa48j6nzba18kdnx79n5gvzfn4-guymager-0.8.13 \
  /nix/store/hm0nfd54zarcafzfg71mnmixf7avybia-libbfio-20240414
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473005-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pk4pa9aqar6nhlnrkbf8iy2y0b58hm4c-libbfio-20240414
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473005-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pjdp7gl52wrx50238lc8i6pxzl8w88v9-libbfio-20240414
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- guymager
- libbfio

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- guymager
- libbfio

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- libbfio

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- libbfio
