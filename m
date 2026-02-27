From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {nixos/,}kvrocks: init at 2.15.0
Date: Fri, 27 Feb 2026 09:52:14 +0000
Message-ID: <494568.c3971903636@nixpkgs.nixlore.dev>
In-Reply-To: <494568@nixpkgs.nixlore.dev>
References: <494568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494568#issuecomment-3971903636
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494568`
Commit: [`097d161efde7a2843fbde77591cf230e00305596`](https://github.com/NixOS/nixpkgs/commit/097d161efde7a2843fbde77591cf230e00305596) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/097d161efde7a2843fbde77591cf230e00305596..pull/494568/head))
Merge: [`6a9a369c315af9fbe55dc1d6e0bb02b7a4b1e271`](https://github.com/NixOS/nixpkgs/commit/6a9a369c315af9fbe55dc1d6e0bb02b7a4b1e271)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/22480617495

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-494568-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/xf8afkkjmck4qjrhm76z20q1l2f9slq6-hat-trie-0.7.1 \
  /nix/store/p6f5rpmz6wyvgcffcfy3brm8djg2l0dc-kvrocks-2.15.0 \
  /nix/store/8dw51blf1ysn9knm6lvdhp9qwyb5hi2n-kvrocks-test-hook \
  /nix/store/y33h97nr7gwiqd6lindvnb2r8kspikg1-kvrocks_exporter-1.0.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-494568-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/qngyxy1dx82icrpkl00zpr99c63iwxri-hat-trie-0.7.1 \
  /nix/store/j3nh5h879q084snw5mmlh4chq6h9nj01-kvrocks-2.15.0 \
  /nix/store/69wnkrm2z13r6r6615z9yj8h59pmicp2-kvrocks-test-hook \
  /nix/store/agkbx8iwz4kaadksc7zy1mj39gl1k0ih-kvrocks_exporter-1.0.8
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-494568-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/zmkjxwq9nj15b0jfyycm7xa4nmiy322w-hat-trie-0.7.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-494568-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/f6zdi1fvdpxmimg9pgvqjjsg47p3y91h-hat-trie-0.7.1
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- hat-trie
- kvrocks
- kvrocksTestHook
- prometheus-kvrocks-exporter

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- hat-trie
- kvrocks
- kvrocksTestHook
- prometheus-kvrocks-exporter

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- kvrocks
- kvrocksTestHook
- prometheus-kvrocks-exporter

  :white_check_mark: 1 package built:

- hat-trie

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- kvrocks
- kvrocksTestHook
- prometheus-kvrocks-exporter

  :white_check_mark: 1 package built:

- hat-trie
