From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grandorgue: 3.17.2-1 -> 3.17.3-1
Date: Fri, 23 Oct 2026 11:21:48 +0000
Message-ID: <553246.c6363724998@nixpkgs.nixlore.dev>
In-Reply-To: <553246@nixpkgs.nixlore.dev>
References: <553246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553246#issuecomment-6363724998
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 553246`
Commit: [`cbf9886f8a2bbff5fecfa99c323343b6af13d9d0`](https://github.com/NixOS/nixpkgs/commit/cbf9886f8a2bbff5fecfa99c323343b6af13d9d0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cbf9886f8a2bbff5fecfa99c323343b6af13d9d0..pull/553246/head))
Merge: [`93cfa77353f08a7f66eb7c5916f55ec47d672874`](https://github.com/NixOS/nixpkgs/commit/93cfa77353f08a7f66eb7c5916f55ec47d672874)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39943573519/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nd67rfka41bnphxgc0fca2kk33jfkvwz-grandorgue-3.17.3-1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w2nbl87088w77n14bqc3j1nrv3y0jf81-grandorgue-3.17.3-1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c0l5dm3hb3rfma31ih80xwycf49mnsws-grandorgue-3.17.3-1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grandorgue

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grandorgue

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grandorgue
