From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: 17.16.0 -> 17.17.0
Date: Sun, 29 Nov 2026 01:02:11 +0000
Message-ID: <594649.c7248515669@nixpkgs.nixlore.dev>
In-Reply-To: <594649@nixpkgs.nixlore.dev>
References: <594649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594649#issuecomment-7248515669
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594649`
Commit: [`9875bf844f10323a3b48904647a60f656cca8dce`](https://github.com/NixOS/nixpkgs/commit/9875bf844f10323a3b48904647a60f656cca8dce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9875bf844f10323a3b48904647a60f656cca8dce..pull/594649/head))
Merge: [`a410f88b334832f68871d595c84af4aec5933b6f`](https://github.com/NixOS/nixpkgs/commit/a410f88b334832f68871d595c84af4aec5933b6f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46208387976/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bhg7kdb35mcg9499580i1rcq9njlsl49-topgrade-17.17.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jfqv4bwxig8pqnhqw2s2x5j1nndc1x76-topgrade-17.17.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/afvjp3m3cyn3y8z836cd6byncy7jnx09-topgrade-17.17.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- topgrade
