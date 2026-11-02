From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-cte: 3.0.0 -> 5.0.1
Date: Mon, 02 Nov 2026 10:05:57 +0000
Message-ID: <561212.c6574403593@nixpkgs.nixlore.dev>
In-Reply-To: <561212@nixpkgs.nixlore.dev>
References: <561212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561212#issuecomment-6574403593
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 561212`
Commit: [`a20b8677b8076b728d9f35defcc224f6e8bdb99b`](https://github.com/NixOS/nixpkgs/commit/a20b8677b8076b728d9f35defcc224f6e8bdb99b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a20b8677b8076b728d9f35defcc224f6e8bdb99b..pull/561212/head))
Merge: [`9f1e759b4159e9e8e4bbadc5765d93dfa79637e7`](https://github.com/NixOS/nixpkgs/commit/9f1e759b4159e9e8e4bbadc5765d93dfa79637e7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41424518498/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vp3b90ajh0wn2646cwlckkk04sv31lnp-python3.13-django-cte-5.0.1 \
  /nix/store/mn5qllailj9g8dba0y2ps9q3gfbiwfvk-python3.14-django-cte-5.0.1-dist \
  /nix/store/i47q4lzb85bs4cpd8snvsf3sggqbxym0-python3.13-django-cte-5.0.1-dist \
  /nix/store/25m3g2p5vir8870and09bkmabv54rhlz-authentik-2026.5.6 \
  /nix/store/rc9c01zd6r1dlibnmwm9caglwi7c8amh-python3.14-django-cte-5.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b120limysynb8zvmqiszda4rxk1jxi23-authentik-2026.5.6 \
  /nix/store/m3xpyn4xd0y7a0mqjfh56k9szlzc5zwq-python3.13-django-cte-5.0.1-dist \
  /nix/store/44rc6awnmr4lf62y1354jfwvmwxb5blw-python3.14-django-cte-5.0.1-dist \
  /nix/store/zf1gaa8p71s519kncgs7k3d6fy6lmb81-python3.14-django-cte-5.0.1 \
  /nix/store/0pb73xamsfdq9s7m5xmv8nhddprlsljd-python3.13-django-cte-5.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/02gwsrikgv1km4rcmf237d6rwxxvj85m-python3.14-django-cte-5.0.1-dist \
  /nix/store/y297rsqg07dm4fm3pqpwyklnjiwkdmg3-python3.13-django-cte-5.0.1 \
  /nix/store/zsh8nzmawfpvxhxb3ka2c8vk9x2w9shv-python3.13-django-cte-5.0.1-dist \
  /nix/store/yxhabjzazb8j6blbfzmb36hi3wvcp6fh-python3.14-django-cte-5.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.django-cte
- python313Packages.django-cte
- authentik

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.django-cte
- python313Packages.django-cte
- authentik

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.django-cte
- python314Packages.django-cte
