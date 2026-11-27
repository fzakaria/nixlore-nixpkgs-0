From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-embed-video: 1.4.11 -> 1.5.0
Date: Fri, 27 Nov 2026 23:11:43 +0000
Message-ID: <594088.c7229947983@nixpkgs.nixlore.dev>
In-Reply-To: <594088@nixpkgs.nixlore.dev>
References: <594088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594088#issuecomment-7229947983
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594088`
Commit: [`ae1992e573e671b081f3bfeee73bcdb8c220e8b1`](https://github.com/NixOS/nixpkgs/commit/ae1992e573e671b081f3bfeee73bcdb8c220e8b1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae1992e573e671b081f3bfeee73bcdb8c220e8b1..pull/594088/head))
Merge: [`598a9803daf4479936465358d0f9a726393d48bf`](https://github.com/NixOS/nixpkgs/commit/598a9803daf4479936465358d0f9a726393d48bf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46079687545/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/55lkbqwni485xfsq8spcfsrgy6nvvqlj-python3.14-django-embed-video-1.5.0-dist \
  /nix/store/p12hdr94pyd4mij26214jwfa1xdk6plk-python3.13-django-embed-video-1.5.0-dist \
  /nix/store/153grqiwxk42pdz0qfh6g7hyzkc8in7r-python3.14-django-embed-video-1.5.0 \
  /nix/store/k1p6wys2fhc4kmsy6xsbc07xa0bq48xc-python3.13-django-embed-video-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h915nhc9km0w24i3w5jqpqphimgrfpzx-python3.14-django-embed-video-1.5.0 \
  /nix/store/zvjmphhsmppzxz43vy5f931hx2kcjsig-python3.13-django-embed-video-1.5.0 \
  /nix/store/8nqpf3ijpxsc3wfhs3xfpvsqkfpqla3z-python3.14-django-embed-video-1.5.0-dist \
  /nix/store/5kcir2cg8fjlh4b1s1h9b8a54rrv57vy-python3.13-django-embed-video-1.5.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x1yvjmjnzqxmn5yk4bqpnyjgk3sxzi7g-python3.14-django-embed-video-1.5.0-dist \
  /nix/store/7jnygdch09zj48zk9sb8461gipgr5a44-python3.13-django-embed-video-1.5.0-dist \
  /nix/store/j7pfac5qfx5z0hqf6cjmcpvrf6vdpx9r-python3.13-django-embed-video-1.5.0 \
  /nix/store/y7himfbrwgs95yclj4pwipf88dm6h9p1-python3.14-django-embed-video-1.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.django-embed-video
- python313Packages.django-embed-video

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.django-embed-video
- python313Packages.django-embed-video

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.django-embed-video
- python314Packages.django-embed-video
