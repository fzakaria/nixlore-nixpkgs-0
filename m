From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] amule: 3.0.1 -> 3.1.0; amule-api: init
Date: Wed, 30 Sep 2026 17:30:41 +0000
Message-ID: <568736.c5916360358@nixpkgs.nixlore.dev>
In-Reply-To: <568736@nixpkgs.nixlore.dev>
References: <568736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568736#issuecomment-5916360358
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 568736`
Commit: [`7c8458acbd5ae2d97b3688212e31b8bf453c92a6`](https://github.com/NixOS/nixpkgs/commit/7c8458acbd5ae2d97b3688212e31b8bf453c92a6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7c8458acbd5ae2d97b3688212e31b8bf453c92a6..pull/568736/head))
Merge: [`6703eb4940dbc13b302e5e6db130ba7a6a99aff4`](https://github.com/NixOS/nixpkgs/commit/6703eb4940dbc13b302e5e6db130ba7a6a99aff4)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/36750336414/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/69f3jlgr0lr9vz7gdi6ih8hqnpkfw6i6-amule-api-3.1.0 \
  /nix/store/1vyfhc7rwj5pyc70vdi0pjrzyzl39md0-amule-web-3.1.0 \
  /nix/store/qvivxkdy72gchdi12a6pai29yz54m52l-amule-cmd-3.1.0 \
  /nix/store/aq658a9k5f8vb0hr0cp0lqp2w5yiamm5-amule-daemon-3.1.0 \
  /nix/store/ps15nfc7nsfnv723c7h4fi714lfa02jb-amule-3.1.0 \
  /nix/store/njp9zpv6n1qcnrm9ffzv2gd0yzrcvi3h-amule-gui-3.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/xmgsvp75wxcnv0p7lj1c3bghwmjqfisr-amule-cmd-3.1.0 \
  /nix/store/mwypglxdf0biszrl2v3d90i2pa0hxbyl-amule-3.1.0 \
  /nix/store/s1x8vb49lczky8r8bac27ps06lxihbpd-amule-daemon-3.1.0 \
  /nix/store/4i9kjxklfrw32ggixxa3l6p1g2715qa6-amule-api-3.1.0 \
  /nix/store/w3md9hm6cj67wdhrlzr16wrkdzd3wqg0-amule-web-3.1.0 \
  /nix/store/20q7wa2lxzmckjxj0cch75w779sp1jy7-amule-gui-3.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/nv0pg7dj4ff1mp0ffykjwgam60jrjf5x-amule-web-3.1.0 \
  /nix/store/8a5p9ryxzfk4n15jbi93ac6lq3alwd10-amule-cmd-3.1.0 \
  /nix/store/3xzv0k8awffjf3fzxhnv7d6lbbyq49sg-amule-daemon-3.1.0 \
  /nix/store/40al1cy038i77i48ifbj7aa5ggbdlhdj-amule-gui-3.1.0 \
  /nix/store/xvq7j3aygbqmxpyd9f4n70pdsvq2qbpw-amule-api-3.1.0 \
  /nix/store/1qlgywqgh69dg18xxl8v67sc61cy5s9m-amule-3.1.0
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 6 packages built:

- amule
- amule-daemon
- amule-gui
- amule-web
- amule-cmd
- amule-api

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 6 packages built:

- amule
- amule-daemon
- amule-gui
- amule-web
- amule-api
- amule-cmd

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- amule
- amule-api
- amule-cmd
- amule-daemon
- amule-gui
- amule-web
