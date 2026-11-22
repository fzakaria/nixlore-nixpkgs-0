From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxcontrib-confluencebuilder: 3.2.0 -> 3.3.0
Date: Sun, 22 Nov 2026 20:55:56 +0000
Message-ID: <591648.c7085655416@nixpkgs.nixlore.dev>
In-Reply-To: <591648@nixpkgs.nixlore.dev>
References: <591648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591648#issuecomment-7085655416
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591648`
Commit: [`b0755998c7e5cc5c2090620306dea75d016c420f`](https://github.com/NixOS/nixpkgs/commit/b0755998c7e5cc5c2090620306dea75d016c420f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b0755998c7e5cc5c2090620306dea75d016c420f..pull/591648/head))
Merge: [`9ced7b668ba8c3fb754b91edeea8f15fccacf98f`](https://github.com/NixOS/nixpkgs/commit/9ced7b668ba8c3fb754b91edeea8f15fccacf98f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45068746335/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0di214bzw5mb7lj3hs29yk62bwc1a0lf-python3.13-sphinxcontrib-confluencebuilder-3.3.0 \
  /nix/store/h3v2wj8zvllf7knqp5kk7y1vv4azd4k2-python3.13-sphinxcontrib-confluencebuilder-3.3.0-dist \
  /nix/store/hapv9d5kky278ak0s4nz25fmi8b5f05p-python3.14-sphinxcontrib-confluencebuilder-3.3.0 \
  /nix/store/7vbxzm6z8nm68ni507051319k55h4z99-python3.14-sphinxcontrib-confluencebuilder-3.3.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3sbbsnqvnhaj497d4wgsg0jhlh3awawb-python3.14-sphinxcontrib-confluencebuilder-3.3.0 \
  /nix/store/yr6vy7zwqif1yq9hf98y46if810m4fb4-python3.14-sphinxcontrib-confluencebuilder-3.3.0-dist \
  /nix/store/k7yhm39m72l0yky1s6rihvj5cah0vzwh-python3.13-sphinxcontrib-confluencebuilder-3.3.0 \
  /nix/store/72lms8rb47v80xc8rli6g2aj1jcrixdx-python3.13-sphinxcontrib-confluencebuilder-3.3.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ig5l6l4ifhpamqdgc9x0x732xfbi5fnq-python3.14-sphinxcontrib-confluencebuilder-3.3.0-dist \
  /nix/store/45xxgx6bqzcvyhdxvmpw7832zsy5r8ps-python3.13-sphinxcontrib-confluencebuilder-3.3.0 \
  /nix/store/vgda8pd27xab04jxp3z68g64mbmh913b-python3.14-sphinxcontrib-confluencebuilder-3.3.0 \
  /nix/store/d7ysk27kcwy6145yrvcj7lymxz8a0xqj-python3.13-sphinxcontrib-confluencebuilder-3.3.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.sphinxcontrib-confluencebuilder
- python313Packages.sphinxcontrib-confluencebuilder

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.sphinxcontrib-confluencebuilder
- python313Packages.sphinxcontrib-confluencebuilder

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.sphinxcontrib-confluencebuilder
- python314Packages.sphinxcontrib-confluencebuilder
