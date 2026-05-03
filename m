From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] algol68g: 3.11.3 -> 3.12.0
Date: Sun, 03 May 2026 17:57:14 +0000
Message-ID: <516170.c4366800936@nixpkgs.nixlore.dev>
In-Reply-To: <516170@nixpkgs.nixlore.dev>
References: <516170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516170#issuecomment-4366800936
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516170`
Commit: [`e88e91036f89b0e62bdc6f0d1e3cd60f6cde9356`](https://github.com/NixOS/nixpkgs/commit/e88e91036f89b0e62bdc6f0d1e3cd60f6cde9356) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e88e91036f89b0e62bdc6f0d1e3cd60f6cde9356..pull/516170/head))
Merge: [`2eab5ea35c75e69ee6989dab39da48beb75242d3`](https://github.com/NixOS/nixpkgs/commit/2eab5ea35c75e69ee6989dab39da48beb75242d3)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25286311343

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516170-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/z18s1n5wpmgqbvw8fn20r4w7j6g6gimv-algol68g-3.12.0 \
  /nix/store/rnwq7y03li5lxhgwg3h4z23g1znbk318-algol68g-3.12.0-doc \
  /nix/store/4b55jsyjsflfnih5zgy278x1vvpz3lxv-algol68g-3.12.0-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516170-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/4mp0gmwm0mflihs5iz84z1q62kn9qs3m-algol68g-3.12.0 \
  /nix/store/rdpzjsvgjwy81769l2rwz9c14vdlh2hs-algol68g-3.12.0-doc \
  /nix/store/d5zndkja6qibi3nd5gxsc4kb3ykqpxa8-algol68g-3.12.0-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516170-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ipqr7ciy4pzs33vdiqwgiy0qp42pspzj-algol68g-3.12.0 \
  /nix/store/5zynzd5889apsl8dlc1wsqm4kg4f3g2p-algol68g-3.12.0-doc \
  /nix/store/a8g01aywc1x9pfvwjchajpsrq8pb0lla-algol68g-3.12.0-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516170-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/871c0llh0r01ghsw27bchjgs296kfyp1-algol68g-3.12.0 \
  /nix/store/10vpg11al9rwn4h2z41axisvykmj0sjv-algol68g-3.12.0-doc \
  /nix/store/6lgpc91p207g3nxqfi6nmrm6ljy95d7g-algol68g-3.12.0-man
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- algol68g
- algol68g.doc
- algol68g.man

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- algol68g
- algol68g.doc
- algol68g.man

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- algol68g
- algol68g.doc
- algol68g.man

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- algol68g
- algol68g.doc
- algol68g.man
