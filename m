From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wanderer: 0.21.0 -> 0.21.1
Date: Fri, 23 Oct 2026 22:22:03 +0000
Message-ID: <577709.c6375905017@nixpkgs.nixlore.dev>
In-Reply-To: <577709@nixpkgs.nixlore.dev>
References: <577709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577709#issuecomment-6375905017
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577709`
Commit: [`d5d9ef6730bc7a0fb81532d96a22ab36da296a35`](https://github.com/NixOS/nixpkgs/commit/d5d9ef6730bc7a0fb81532d96a22ab36da296a35) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d5d9ef6730bc7a0fb81532d96a22ab36da296a35..pull/577709/head))
Merge: [`0a77b9ad7a04863877d74f022f8cb3f7781fb2fd`](https://github.com/NixOS/nixpkgs/commit/0a77b9ad7a04863877d74f022f8cb3f7781fb2fd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40032460462/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ig1kmfaq24ma1xizvvqjik5csch5fdf6-wanderer-0.21.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fsknw3raiqyqrs0g5rpn4b2x1r2cmxxs-wanderer-0.21.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sp2plfxgn0xbmbb4fqn8mz5xxqsa1vr8-wanderer-0.21.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wanderer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wanderer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wanderer
