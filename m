From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubebuilder: 4.15.0 -> 4.16.0
Date: Thu, 22 Oct 2026 20:29:49 +0000
Message-ID: <561931.c6350627869@nixpkgs.nixlore.dev>
In-Reply-To: <561931@nixpkgs.nixlore.dev>
References: <561931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561931#issuecomment-6350627869
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561931`
Commit: [`d2bcf45e2041781819f663c8af5c20b7dcfeb792`](https://github.com/NixOS/nixpkgs/commit/d2bcf45e2041781819f663c8af5c20b7dcfeb792) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d2bcf45e2041781819f663c8af5c20b7dcfeb792..pull/561931/head))
Merge: [`4f962ce623293fb921ffc6a03a6b0dfae85d0643`](https://github.com/NixOS/nixpkgs/commit/4f962ce623293fb921ffc6a03a6b0dfae85d0643)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39846820198/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sdv1cdyfn645sjghcqia5y7zy4gvjr9b-kubebuilder-4.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dvzpa8254p5xkd56j31gx1pnv125mrpw-kubebuilder-4.16.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dkk0sldb595v43kw1hzzqavsrfmnpb82-kubebuilder-4.16.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubebuilder

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubebuilder

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kubebuilder
