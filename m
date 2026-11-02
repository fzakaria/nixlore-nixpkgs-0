From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] algol68g: 3.12.3 -> 3.13.4
Date: Mon, 02 Nov 2026 20:39:14 +0000
Message-ID: <582290.c6587905996@nixpkgs.nixlore.dev>
In-Reply-To: <582290@nixpkgs.nixlore.dev>
References: <582290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582290#issuecomment-6587905996
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 582290`
Commit: [`ccdb03068d7870b6c7f822dc001b0533157772e1`](https://github.com/NixOS/nixpkgs/commit/ccdb03068d7870b6c7f822dc001b0533157772e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ccdb03068d7870b6c7f822dc001b0533157772e1..pull/582290/head))
Merge: [`10270e053d0b64f681266c27609322e4884b120e`](https://github.com/NixOS/nixpkgs/commit/10270e053d0b64f681266c27609322e4884b120e)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/41520186862/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/xghs6fmm5x3yhdqm57lg4w5j4302kw3y-algol68g-3.13.4 \
  /nix/store/k6ywaabck30brlc219v9ss5wh4z1hmhy-algol68g-3.13.4-man \
  /nix/store/v3np5dsd88j0vz71p2jxpn0l07c7rwsz-algol68g-3.13.4-doc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ql4k9l11glgl4dygs13sl73zbpy5zjqv-algol68g-3.13.4 \
  /nix/store/f5llx65hap9ifzpb7pmhv1ppxl82jg88-algol68g-3.13.4-man \
  /nix/store/mrzgy6c5haqb1fy0h7qzi40mbs8yjglq-algol68g-3.13.4-doc
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/fv0z9i7sjmgkkm4bs9pry033gkfcbvhf-algol68g-3.13.4-doc \
  /nix/store/h5j3pd51f4www1zjdqsbkjxvc79if5wn-algol68g-3.13.4 \
  /nix/store/kxwvhxbjcyiybsqrn4z29126hhhyg1da-algol68g-3.13.4-man
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- algol68g

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- algol68g

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- algol68g
