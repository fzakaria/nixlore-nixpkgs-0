From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xq-xml: add progrm_jarvis to maintainers
Date: Sun, 05 Apr 2026 00:02:04 +0000
Message-ID: <504972.c4187954478@nixpkgs.nixlore.dev>
In-Reply-To: <504972@nixpkgs.nixlore.dev>
References: <504972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504972#issuecomment-4187954478
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504972`
Commit: [`c33de3d997afb86b0bda7f8a52ae1fc76b39c50d`](https://github.com/NixOS/nixpkgs/commit/c33de3d997afb86b0bda7f8a52ae1fc76b39c50d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c33de3d997afb86b0bda7f8a52ae1fc76b39c50d..pull/504972/head))
Merge: [`e6a7a95ee1ec7a3c2b894c430af6cef03e0cc018`](https://github.com/NixOS/nixpkgs/commit/e6a7a95ee1ec7a3c2b894c430af6cef03e0cc018)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23990252660

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504972-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nsy4l311m2v6ma43j67rmf53p5fxp103-xq-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504972-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fb841r7fmf903sk6fsjiw11yrjz6lsjz-xq-1.4.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504972-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4ssc1fx40xsk69hfayz77kc1j9x59r9r-xq-1.4.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504972-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qh8fwr0j5g4bqyxsav1vxgjg53zz7yxd-xq-1.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xq-xml

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xq-xml

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- xq-xml

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- xq-xml
