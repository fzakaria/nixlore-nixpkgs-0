From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smpq: remove override
Date: Sun, 25 Jan 2026 17:12:17 +0000
Message-ID: <483685.c3796971572@nixpkgs.nixlore.dev>
In-Reply-To: <483685@nixpkgs.nixlore.dev>
References: <483685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483685#issuecomment-3796971572
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483685`
Commit: [`6032e2cb5532a635c5063653661e46c947384acb`](https://github.com/NixOS/nixpkgs/commit/6032e2cb5532a635c5063653661e46c947384acb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6032e2cb5532a635c5063653661e46c947384acb..pull/483685/head))
Merge: [`b0b4d6c325b9224b8aa6d49cd54d75b3234ec34c`](https://github.com/NixOS/nixpkgs/commit/b0b4d6c325b9224b8aa6d49cd54d75b3234ec34c)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21336315873

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-483685-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/k9piaxq1z2hjhwr10hprw5qf1ifqm3j6-devilutionx-1.5.5 \
  /nix/store/dlgb0czyvpgxcdr0fqrg7vrhyzx1zilb-smpq-1.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-483685-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7gpnnrc68xp0zd5bxg9aypvjh4gvdpcm-devilutionx-1.5.5 \
  /nix/store/g83aiw1pnrpk3r07k37s6b159mv33ls0-smpq-1.6
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- devilutionx
- smpq

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- devilutionx
- smpq

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
