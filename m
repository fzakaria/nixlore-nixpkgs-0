From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] motrix-next: 3.6.8 -> 3.8.3, disable tests on macOS
Date: Sun, 26 Apr 2026 01:17:37 +0000
Message-ID: <509972.c4320977199@nixpkgs.nixlore.dev>
In-Reply-To: <509972@nixpkgs.nixlore.dev>
References: <509972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509972#issuecomment-4320977199
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509972`
Commit: [`123ddea7a94abfe357a1e28fad55505a5fcda828`](https://github.com/NixOS/nixpkgs/commit/123ddea7a94abfe357a1e28fad55505a5fcda828) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/123ddea7a94abfe357a1e28fad55505a5fcda828..pull/509972/head))
Merge: [`f446b22d41c25d0158a8abfecd7bae70f6e3107f`](https://github.com/NixOS/nixpkgs/commit/f446b22d41c25d0158a8abfecd7bae70f6e3107f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24944694868

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509972-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a2ap8gpid73y34n36mp9l906j3jb15jb-motrix-next-3.8.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509972-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/h3kp0qxc69z5n769r7f7plmknpsb5cxi-motrix-next-3.8.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509972-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/22p73y1092ickdg5ah8dxqx6f4wj3alw-motrix-next-3.8.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509972-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yvcypkjjscpdfkd03jr48h9w4sxs2n9i-motrix-next-3.8.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- motrix-next

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- motrix-next

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- motrix-next

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- motrix-next
