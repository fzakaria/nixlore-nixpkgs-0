From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-cte: 3.0.0 -> 5.0.1
Date: Fri, 23 Oct 2026 00:39:17 +0000
Message-ID: <561212.c6354551929@nixpkgs.nixlore.dev>
In-Reply-To: <561212@nixpkgs.nixlore.dev>
References: <561212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561212#issuecomment-6354551929
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561212`
Commit: [`4a2512780b5e527ed1280a0ba9238430729ebb1c`](https://github.com/NixOS/nixpkgs/commit/4a2512780b5e527ed1280a0ba9238430729ebb1c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4a2512780b5e527ed1280a0ba9238430729ebb1c..pull/561212/head))
Merge: [`4b677dd7b3c50a89f01cc6ec5bbc8cdf83e89fa4`](https://github.com/NixOS/nixpkgs/commit/4b677dd7b3c50a89f01cc6ec5bbc8cdf83e89fa4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39877780056/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/84x9nrzq97aiqxc79fl1y4yy2yc4nv5p-python3.14-django-cte-4.0.0 \
  /nix/store/yjmhgsc9ia6fr41li7v970mf0bmg58zb-python3.13-django-cte-4.0.0-dist \
  /nix/store/777jqz7vnzdjjkl5cm3qhv4vigj2s1b2-python3.14-django-cte-4.0.0-dist \
  /nix/store/a9c07yls8gq8d9jkfz4i27679k85p2wy-python3.13-django-cte-4.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4w8qaqy5ly7firba8y3bjd2dwkd5q2y4-python3.14-django-cte-4.0.0-dist \
  /nix/store/52xqhh4v5d2axl987kv8ihxw9c69ql72-python3.13-django-cte-4.0.0 \
  /nix/store/31950il3n9wimxc55wi2lrwl4mbs7pz4-python3.13-django-cte-4.0.0-dist \
  /nix/store/xs7ffk0dq720vg4y6b3yrf08rnkcl2aq-python3.14-django-cte-4.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6jg7h3brgr4vgwicnj8mpgv64q0jxqgp-python3.14-django-cte-4.0.0-dist \
  /nix/store/f4wps72bdnc2bagzrlqjafax15rjqflx-python3.13-django-cte-4.0.0 \
  /nix/store/dlnd7f5di1kqyhl4l6pwv7vikjb5w39p-python3.13-django-cte-4.0.0-dist \
  /nix/store/hnys2a9adlrq2gq46dq0dsciyaf8aw8q-python3.14-django-cte-4.0.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- authentik

  :white_check_mark: 2 packages built:

- python313Packages.django-cte
- python314Packages.django-cte

---
### `aarch64-linux`

  :x: 1 package failed to build:

- authentik

  :white_check_mark: 2 packages built:

- python313Packages.django-cte
- python314Packages.django-cte

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.django-cte
- python314Packages.django-cte
