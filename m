From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knope: init at 0.22.4
Date: Thu, 09 Apr 2026 01:11:06 +0000
Message-ID: <508140.c4210773803@nixpkgs.nixlore.dev>
In-Reply-To: <508140@nixpkgs.nixlore.dev>
References: <508140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508140#issuecomment-4210773803
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#508140](https://github.com/NixOS/nixpkgs/pull/508140)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508140`
Commit: [`0fcf72776a7ba9cc636a0a0011ee9791c51f9094`](https://github.com/NixOS/nixpkgs/commit/0fcf72776a7ba9cc636a0a0011ee9791c51f9094) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0fcf72776a7ba9cc636a0a0011ee9791c51f9094..pull/508140/head))
Merge: [`590f4ef7212f64789ff5c319c740a84d1ba5325a`](https://github.com/NixOS/nixpkgs/commit/590f4ef7212f64789ff5c319c740a84d1ba5325a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24166399916

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508140-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vad4vsvwzifhvkbxkbn5jwjb169vkcpl-knope-0.22.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508140-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a413frv3w4cmxz61p2vbyfbrm8rxi9vx-knope-0.22.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-508140-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/09jbfw6p4hwa9540gjgkm395gxy7hddz-knope-0.22.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-508140-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/h4hb6s7vv41v70zadi466cp82r7brld3-knope-0.22.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- knope

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- knope

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- knope

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- knope
