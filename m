From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-ical: 1.9.2 -> 1.10.0
Date: Mon, 30 Nov 2026 00:27:01 +0000
Message-ID: <595189.c7265279196@nixpkgs.nixlore.dev>
In-Reply-To: <595189@nixpkgs.nixlore.dev>
References: <595189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595189#issuecomment-7265279196
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595189`
Commit: [`56274e29888e3df13e839611c8508750381a1887`](https://github.com/NixOS/nixpkgs/commit/56274e29888e3df13e839611c8508750381a1887) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/56274e29888e3df13e839611c8508750381a1887..pull/595189/head))
Merge: [`5fcfc518b451c4d32f06bc44977545758c081005`](https://github.com/NixOS/nixpkgs/commit/5fcfc518b451c4d32f06bc44977545758c081005)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46326154517/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m3kyzbkqkdpc6yynjh63lc3nvgfwzz76-python3.13-django-ical-1.10.0-dist \
  /nix/store/4hfiaj355vvhlappi4ij9grbambvvi8s-inventree-1.7.2-dist \
  /nix/store/mdrfpxy4ym7ym11vv9xzbiq2jf3fnbyy-python3.13-django-ical-1.10.0 \
  /nix/store/x44mkk6l0y7q2pn94ah2x8j006ijs54y-python3.14-django-ical-1.10.0 \
  /nix/store/f7dc0ghb6wxaahiwxv8jy08p94w1na6g-python3.14-django-ical-1.10.0-dist \
  /nix/store/ad5lc0rhpc5wrjb314fb56565drfa639-inventree-1.7.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nc13d0mi8yba1y7rynqyjxr6yw2d0lyp-python3.14-django-ical-1.10.0 \
  /nix/store/sv86v1qa6vf3zvi96lj2n7vrxi5s7zm9-inventree-1.7.2-dist \
  /nix/store/92f8byxlwmdn8bvig5f03svfzgirl932-inventree-1.7.2 \
  /nix/store/xmiayqfsrr3gxxw6p2x2shcpga5fnxc7-python3.14-django-ical-1.10.0-dist \
  /nix/store/xwn2fqb1dcrsnqzzric79mldm32z35vr-python3.13-django-ical-1.10.0-dist \
  /nix/store/8r5w245qdpimg8nq21fnc4nxpf32xbpm-python3.13-django-ical-1.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xw9835dj33mqnhvagc9q40sggpalnlsi-python3.14-django-ical-1.10.0-dist \
  /nix/store/w1m5a29nqc9mxmawvb4nmrswwzx1b3g2-python3.14-django-ical-1.10.0 \
  /nix/store/4hxrnimxv8qi6jb9ifrxnc5ljxdbr7j2-python3.13-django-ical-1.10.0 \
  /nix/store/5r8yw7zdi43i2qjxprwpy4ba0jiz0sn0-python3.13-django-ical-1.10.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.django-ical
- python314Packages.django-ical
- inventree

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.django-ical
- python313Packages.django-ical
- inventree

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.django-ical
- python314Packages.django-ical
