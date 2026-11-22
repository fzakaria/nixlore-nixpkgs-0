From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlantis: 0.49.0 -> 0.50.0
Date: Sun, 22 Nov 2026 09:35:47 +0000
Message-ID: <591533.c7077247860@nixpkgs.nixlore.dev>
In-Reply-To: <591533@nixpkgs.nixlore.dev>
References: <591533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591533#issuecomment-7077247860
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591533`
Commit: [`0092009e089f6fd8153b87ff3f71719ef8c16f79`](https://github.com/NixOS/nixpkgs/commit/0092009e089f6fd8153b87ff3f71719ef8c16f79) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0092009e089f6fd8153b87ff3f71719ef8c16f79..pull/591533/head))
Merge: [`933fb98f4fd1213c3962ebbb19bcdd3c173e1045`](https://github.com/NixOS/nixpkgs/commit/933fb98f4fd1213c3962ebbb19bcdd3c173e1045)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45006981412/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8nx7imhlwn8qkhff5p553s6d66xnqvl0-atlantis-0.50.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yhnd0gy3kgf6hpzdzd8mlz89rph35wbm-atlantis-0.50.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nwiqvvlb3zi3dj6q94aimf2g67q9rws4-atlantis-0.50.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- atlantis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- atlantis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- atlantis
