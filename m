From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miro: 0.8.1 -> 0.10.1
Date: Sat, 08 Aug 2026 12:53:51 +0000
Message-ID: <525436.c5226189612@nixpkgs.nixlore.dev>
In-Reply-To: <525436@nixpkgs.nixlore.dev>
References: <525436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525436#issuecomment-5226189612
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 525436`
Commit: [`cc0e43d22ab54951ccdd311bf414d02e5d250597`](https://github.com/NixOS/nixpkgs/commit/cc0e43d22ab54951ccdd311bf414d02e5d250597) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc0e43d22ab54951ccdd311bf414d02e5d250597..pull/525436/head))
Merge: [`2416aa1132fe8bd5e106373a6e22b000e172875d`](https://github.com/NixOS/nixpkgs/commit/2416aa1132fe8bd5e106373a6e22b000e172875d)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/31257533914/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qzjw82yfm5gvx8wil2paf2z07k1yyk8x-miro-0.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v339nzx3li0r3mf9wbbyw1i9yb4aq02q-miro-0.10.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- miro

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- miro

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
