From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxvg: 0.0.7 -> 0.0.9
Date: Wed, 21 Oct 2026 23:43:01 +0000
Message-ID: <567282.c6329056466@nixpkgs.nixlore.dev>
In-Reply-To: <567282@nixpkgs.nixlore.dev>
References: <567282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567282#issuecomment-6329056466
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567282`
Commit: [`10b6c0ffd053522f68dedbc47dd791484d3ebd0f`](https://github.com/NixOS/nixpkgs/commit/10b6c0ffd053522f68dedbc47dd791484d3ebd0f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/10b6c0ffd053522f68dedbc47dd791484d3ebd0f..pull/567282/head))
Merge: [`ef9980498aedc022fde1ed64ff2e8a5862725ff9`](https://github.com/NixOS/nixpkgs/commit/ef9980498aedc022fde1ed64ff2e8a5862725ff9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39694071243/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sp8p3wk15n0jwbk1ad4xjn4f5svjhg3a-oxvg-0.0.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7fzzqs74r10wk00kvxbi4r4hwpgrw49b-oxvg-0.0.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/whzq7wqg22a6clp9556pcdisvng93g7v-oxvg-0.0.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- oxvg

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- oxvg

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- oxvg
