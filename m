From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olvid: 3.1.1 -> 3.3.0
Date: Thu, 22 Oct 2026 11:42:55 +0000
Message-ID: <564796.c6339891545@nixpkgs.nixlore.dev>
In-Reply-To: <564796@nixpkgs.nixlore.dev>
References: <564796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564796#issuecomment-6339891545
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 564796`
Commit: [`d05d51dae38793e212b480fecc09553927bc882f`](https://github.com/NixOS/nixpkgs/commit/d05d51dae38793e212b480fecc09553927bc882f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d05d51dae38793e212b480fecc09553927bc882f..pull/564796/head))
Merge: [`efd135f6447a12d650065276c8393bf81267fc62`](https://github.com/NixOS/nixpkgs/commit/efd135f6447a12d650065276c8393bf81267fc62)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39771058698/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zlkbilc3gi84aw1gzvp2pk5i663q9zqn-olvid-3.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/70qw6vsrkn62j74c29dh4lh19n2c7g8k-olvid-3.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- olvid

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- olvid

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
