From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sydbox: 3.59.0 -> 3.60.0
Date: Tue, 24 Nov 2026 16:27:56 +0000
Message-ID: <592611.c7137708032@nixpkgs.nixlore.dev>
In-Reply-To: <592611@nixpkgs.nixlore.dev>
References: <592611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592611#issuecomment-7137708032
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 592611 -a pkgsStatic.sydbox`
Commit: [`4299f35ed59dcd6fe398ead2d693f6c10857415d`](https://github.com/NixOS/nixpkgs/commit/4299f35ed59dcd6fe398ead2d693f6c10857415d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4299f35ed59dcd6fe398ead2d693f6c10857415d..pull/592611/head))
Merge: [`d6574146f1bc68f518fec84348ce126e8cfbf8ab`](https://github.com/NixOS/nixpkgs/commit/d6574146f1bc68f518fec84348ce126e8cfbf8ab)

Triggered by @hmenke (1903556)
Logs: https://github.com/hmenke/nixpkgs-review-gha/actions/runs/45429107371/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/fza97lf3p9dklxw9kmry43ha4ngcqp6r-sydbox-static-x86_64-unknown-linux-musl-3.60.0-man \
  /nix/store/8b65smk3lkqvpq77ymakjdykbb9xahl6-sydbox-3.60.0 \
  /nix/store/ql77c2hxnkfjc28lg6v6mcgh53gm7lb5-sydbox-3.60.0-man \
  /nix/store/xwd5n3vdkc2myp28a3i1436c8lv1i15n-sydbox-static-x86_64-unknown-linux-musl-3.60.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/v7a2rajwxy32zzhsm9iyrn0y5nrxwr60-sydbox-static-aarch64-unknown-linux-musl-3.60.0 \
  /nix/store/xzc0r3s74mysl4y94844ynv37cvbg59z-sydbox-3.60.0-man \
  /nix/store/43l4sv126259xaxw3d89qbz5cgcp33vq-sydbox-3.60.0 \
  /nix/store/3vczcwhhfikhx6kn4r8izkdfvngckfq9-sydbox-static-aarch64-unknown-linux-musl-3.60.0-man
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- sydbox
- pkgsStatic.sydbox

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- sydbox
- pkgsStatic.sydbox
