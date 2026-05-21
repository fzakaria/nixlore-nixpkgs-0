From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringboard: 0.14.0-unstable-2026-01-19 -> 0.16.2
Date: Thu, 21 May 2026 05:44:43 +0000
Message-ID: <520197.c4505147275@nixpkgs.nixlore.dev>
In-Reply-To: <520197@nixpkgs.nixlore.dev>
References: <520197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520197#issuecomment-4505147275
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520197`
Commit: [`ba1a8be929e3ba3667141ceb4acb6588bda507ae`](https://github.com/NixOS/nixpkgs/commit/ba1a8be929e3ba3667141ceb4acb6588bda507ae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba1a8be929e3ba3667141ceb4acb6588bda507ae..pull/520197/head))
Merge: [`4a03e80cb5d90797ffb8e9baac844560decc8863`](https://github.com/NixOS/nixpkgs/commit/4a03e80cb5d90797ffb8e9baac844560decc8863)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26207295976

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520197-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/fbjx51jfqmxdbmrc7iqwg1pq80562sba-ringboard-wayland-0.16.2 \
  /nix/store/6n1q5f2h3i5mf1v9yll59vah2xd9qzl5-ringboard-0.16.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520197-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/21295vw6r45cm6b51mq0lsybxrcgkdpb-ringboard-0.16.2 \
  /nix/store/h4kibpg5dydqkd3v5475x0hmg31gcvim-ringboard-wayland-0.16.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ringboard
- ringboard-wayland

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ringboard
- ringboard-wayland

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
