From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: 1.2.0 -> 2.0.0
Date: Sun, 26 Jul 2026 03:02:13 +0000
Message-ID: <545821.c5081724955@nixpkgs.nixlore.dev>
In-Reply-To: <545821@nixpkgs.nixlore.dev>
References: <545821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545821#issuecomment-5081724955
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 545821`
Commit: [`66fbf956a07c6366b935f7f65583d0d2d950e815`](https://github.com/NixOS/nixpkgs/commit/66fbf956a07c6366b935f7f65583d0d2d950e815) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/66fbf956a07c6366b935f7f65583d0d2d950e815..pull/545821/head))
Merge: [`804e3a6ffa1bd65a184f4da754a9d28c713aca6c`](https://github.com/NixOS/nixpkgs/commit/804e3a6ffa1bd65a184f4da754a9d28c713aca6c)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/30185294840/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/p28kjsgfz1djw38y4vsnmj4xlcm36xfv-himalaya-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/arkb4387q97yw5sz2jafjfgh2k6szw24-himalaya-2.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/h36qh3j0vg9rmwhhrgg5jir2cxn471cl-himalaya-2.0.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- himalaya

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- himalaya

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- himalaya
