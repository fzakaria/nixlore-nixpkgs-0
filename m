From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrb: fix build due to unused variable name
Date: Sat, 14 Nov 2026 11:01:58 +0000
Message-ID: <588074.c6876290054@nixpkgs.nixlore.dev>
In-Reply-To: <588074@nixpkgs.nixlore.dev>
References: <588074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588074#issuecomment-6876290054
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 588074`
Commit: [`d15958090d6bfe5d4900688697659d69c19640d8`](https://github.com/NixOS/nixpkgs/commit/d15958090d6bfe5d4900688697659d69c19640d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d15958090d6bfe5d4900688697659d69c19640d8..pull/588074/head))
Merge: [`cc2f62b3e741ceac27111c3638b3b151dcf815ee`](https://github.com/NixOS/nixpkgs/commit/cc2f62b3e741ceac27111c3638b3b151dcf815ee)

Triggered by @gabyx (647437)
Logs: https://github.com/gabyx/nixpkgs-review-gha/actions/runs/43587733854/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gabyx-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gabyx-nixpkgs-review-gha.cachix.org-1:WmO023mKYUX1kbPU+7usdmSQ5T8wGdTePPJHkcmlYws=
  ' \
  /nix/store/f13ljpvk94bbdm77pjgplih2ba3xhrdv-vrb-0.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gabyx-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gabyx-nixpkgs-review-gha.cachix.org-1:WmO023mKYUX1kbPU+7usdmSQ5T8wGdTePPJHkcmlYws=
  ' \
  /nix/store/7062sgvbbri1smr1fjigjhfly1mykwv8-vrb-0.5.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- vrb

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- vrb

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
