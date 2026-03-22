From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] tkey-ssh-agent: 1.0.0 -> 1.1.0
Date: Sun, 22 Mar 2026 02:46:15 +0000
Message-ID: <501998.c4105171049@nixpkgs.nixlore.dev>
In-Reply-To: <501998@nixpkgs.nixlore.dev>
References: <501998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501998#issuecomment-4105171049
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501998`
Commit: [`d81cccdcd258dde209ee34da0f0f054813f870a8`](https://github.com/NixOS/nixpkgs/commit/d81cccdcd258dde209ee34da0f0f054813f870a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d81cccdcd258dde209ee34da0f0f054813f870a8..pull/501998/head))
Merge: [`22d2c68cd1d043832efeeed32fae92300a84fae8`](https://github.com/NixOS/nixpkgs/commit/22d2c68cd1d043832efeeed32fae92300a84fae8)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23394074030

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501998-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nw8r9arqlxc41pijz9nm13slaya9zdnv-tkey-ssh-agent-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501998-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7vagmzm065qd6rzc26lfjbxsy9hpwim7-tkey-ssh-agent-1.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501998-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/c67ivcqqmisl19g3qhgxh5kjgqqqkds3-tkey-ssh-agent-1.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501998-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/d1qywa5lf88xzppidsfl0l6a9i0c3z4a-tkey-ssh-agent-1.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tkey-ssh-agent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tkey-ssh-agent

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tkey-ssh-agent

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tkey-ssh-agent
