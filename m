From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iay: 0.5.0 -> 0.5.1
Date: Fri, 23 Oct 2026 12:07:26 +0000
Message-ID: <552369.c6364503119@nixpkgs.nixlore.dev>
In-Reply-To: <552369@nixpkgs.nixlore.dev>
References: <552369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552369#issuecomment-6364503119
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 552369`
Commit: [`450869dd17ee6784f09cb2ac1e0abcc4fc8df408`](https://github.com/NixOS/nixpkgs/commit/450869dd17ee6784f09cb2ac1e0abcc4fc8df408) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/450869dd17ee6784f09cb2ac1e0abcc4fc8df408..pull/552369/head))
Merge: [`379319b3c042c2792d9b9ac523c9f891b5f4da8d`](https://github.com/NixOS/nixpkgs/commit/379319b3c042c2792d9b9ac523c9f891b5f4da8d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39949731537/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ibg1mhx2143gy0xrpkdi8abgazds8q6k-iay-0.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6fnqgb4ixpb1ac2ijv0r1473ygl42rpg-iay-0.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gsgyb1sgv4mxjbpq4gcg620k98k83mi9-iay-0.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- iay

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- iay

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- iay
