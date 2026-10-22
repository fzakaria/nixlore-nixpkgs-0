From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kea: 3.2.0 -> 3.2.1
Date: Thu, 22 Oct 2026 07:18:56 +0000
Message-ID: <568842.c6335106058@nixpkgs.nixlore.dev>
In-Reply-To: <568842@nixpkgs.nixlore.dev>
References: <568842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568842#issuecomment-6335106058
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568842`
Commit: [`9964c76c44fa726d663fa50e8a9d0ccdadac19b5`](https://github.com/NixOS/nixpkgs/commit/9964c76c44fa726d663fa50e8a9d0ccdadac19b5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9964c76c44fa726d663fa50e8a9d0ccdadac19b5..pull/568842/head))
Merge: [`0d853af5969d1e73155473d813c597732564c481`](https://github.com/NixOS/nixpkgs/commit/0d853af5969d1e73155473d813c597732564c481)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39635858864/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mazzgcwd58g1alzjyk1fvqgvklyshp6a-kea-3.2.1-python \
  /nix/store/m9kshvjhiivsd0gpdy5n4a6wyf0pf8zp-kea-3.2.1 \
  /nix/store/qz44av0zgl1a1wjs1cdz9c2zj4gsfkcc-kea-3.2.1-doc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n3qa4cgxibrc5nmwznrsfy62i7gg5jbf-kea-3.2.1 \
  /nix/store/kkb0sw93srpkl2hhj22871b1syqh7bjr-kea-3.2.1-python \
  /nix/store/d3vpyv58kbix7jk6g564hcm0pmjschj7-kea-3.2.1-doc
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- kea

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- tests.nixos-functions.nixos-test
- nixos-install-tools

  :white_check_mark: 1 package built:

- kea

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
