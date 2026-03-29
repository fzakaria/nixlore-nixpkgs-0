From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chuck: xcbuild not required
Date: Sun, 29 Mar 2026 23:01:03 +0000
Message-ID: <502962.c4151261869@nixpkgs.nixlore.dev>
In-Reply-To: <502962@nixpkgs.nixlore.dev>
References: <502962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502962#issuecomment-4151261869
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502962`
Commit: [`59e03c4656e6262ade93bdb22befb9911759c86e`](https://github.com/NixOS/nixpkgs/commit/59e03c4656e6262ade93bdb22befb9911759c86e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/59e03c4656e6262ade93bdb22befb9911759c86e..pull/502962/head))
Merge: [`07aaf8728fb953b88267f661fc8c68230e724403`](https://github.com/NixOS/nixpkgs/commit/07aaf8728fb953b88267f661fc8c68230e724403)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23721036194

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502962-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1h4cn0xdv8938glbl9fg6qpapnbk1mdl-chuck-1.5.5.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502962-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/awqrwnzsvdckh9cn7xh3kkd9kwib8vp9-chuck-1.5.5.6
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- chuck

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- chuck
