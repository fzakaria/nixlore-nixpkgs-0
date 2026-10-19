From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytest-docker: 3.2.5 -> 3.2.6
Date: Mon, 19 Oct 2026 10:01:08 +0000
Message-ID: <575827.c6264631430@nixpkgs.nixlore.dev>
In-Reply-To: <575827@nixpkgs.nixlore.dev>
References: <575827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575827#issuecomment-6264631430
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575827`
Commit: [`a2a1a36a4dec94a73c3535cbed09b254cd4fd159`](https://github.com/NixOS/nixpkgs/commit/a2a1a36a4dec94a73c3535cbed09b254cd4fd159) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a2a1a36a4dec94a73c3535cbed09b254cd4fd159..pull/575827/head))
Merge: [`65fccf944ce1e632bb9fccfea42ab1359cca4d3f`](https://github.com/NixOS/nixpkgs/commit/65fccf944ce1e632bb9fccfea42ab1359cca4d3f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39233744350/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qslnd9059znhb3v1fcj7jazr2s98zjdn-python3.13-pytest-docker-3.2.6-dist \
  /nix/store/20iiqi6vnb9bs1hcy8003f18cvnh612k-python3.14-pytest-docker-3.2.6 \
  /nix/store/zcv80r8k7yxq9cqqp9wisqlbf8g35i5m-python3.13-pytest-docker-3.2.6 \
  /nix/store/vpbj7vp9hr8m2iqfg044d615kkxd6yyf-python3.14-pytest-docker-3.2.6-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d6xrbvv5ba3wfbblgwl0sz2kjnr7hfqm-python3.14-pytest-docker-3.2.6-dist \
  /nix/store/qggkgy2pgang7hhar7gs906pjigyv4fi-python3.14-pytest-docker-3.2.6 \
  /nix/store/zsp310dymw87cj0x2n14njis9bk8qy00-python3.13-pytest-docker-3.2.6 \
  /nix/store/cwcxw1n590w5w2wpnqa6ib4nka3lnq1x-python3.13-pytest-docker-3.2.6-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bw51l0dsply6v6zxx199wm7lvv1gp4f3-python3.14-pytest-docker-3.2.6 \
  /nix/store/76fm1b4j9y7b5khq1li98yimc4wqw01r-python3.13-pytest-docker-3.2.6 \
  /nix/store/nxk87s60mwcmvskf44nlyl09wgzgghvn-python3.13-pytest-docker-3.2.6-dist \
  /nix/store/kk6fsjyyy4x5x78b8x06ry1sp7qcbin9-python3.14-pytest-docker-3.2.6-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.pytest-docker
- python314Packages.pytest-docker

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pytest-docker
- python313Packages.pytest-docker

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pytest-docker
- python314Packages.pytest-docker
