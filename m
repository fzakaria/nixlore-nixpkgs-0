From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tock: 2.0.4 -> 2.0.8
Date: Sun, 25 Oct 2026 09:06:52 +0000
Message-ID: <578280.c6395748290@nixpkgs.nixlore.dev>
In-Reply-To: <578280@nixpkgs.nixlore.dev>
References: <578280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578280#issuecomment-6395748290
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578280`
Commit: [`16a2373563fb83bf9732a40b5ddcf31302d7dbb7`](https://github.com/NixOS/nixpkgs/commit/16a2373563fb83bf9732a40b5ddcf31302d7dbb7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/16a2373563fb83bf9732a40b5ddcf31302d7dbb7..pull/578280/head))
Merge: [`775ff74a95afd4cc27394ae3e537ec066747e782`](https://github.com/NixOS/nixpkgs/commit/775ff74a95afd4cc27394ae3e537ec066747e782)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40178278650/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m64bq6p4i492w762vjgl6ilh4ns3jpk1-tock-2.0.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f2y7h2ls1piz74fixhsqcd522idj2sps-tock-2.0.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l55lk3idbw8ynv0f52jl4krvczcrydja-tock-2.0.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tock

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tock

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tock
