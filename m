From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boogie: 3.5.7 -> 3.5.8
Date: Wed, 21 Oct 2026 09:07:57 +0000
Message-ID: <570331.c6312278996@nixpkgs.nixlore.dev>
In-Reply-To: <570331@nixpkgs.nixlore.dev>
References: <570331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570331#issuecomment-6312278996
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570331`
Commit: [`bf837587fd46208f38ee26137202e32951ea18bd`](https://github.com/NixOS/nixpkgs/commit/bf837587fd46208f38ee26137202e32951ea18bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bf837587fd46208f38ee26137202e32951ea18bd..pull/570331/head))
Merge: [`bfca9637770a8bbf202afbb62ae880abfc0ce1c5`](https://github.com/NixOS/nixpkgs/commit/bfca9637770a8bbf202afbb62ae880abfc0ce1c5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39573474379/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z0zd8bhc8wva3xnlgp2m78gg13zvmngc-Boogie-3.5.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c8j8pi39rx951scfclnh2q3149rd12a5-Boogie-3.5.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- boogie (dotnetPackages.Boogie)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- boogie (dotnetPackages.Boogie)

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- boogie (dotnetPackages.Boogie)
