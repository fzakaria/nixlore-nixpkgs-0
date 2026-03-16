From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] depthai-core: init at 3.5.0
Date: Mon, 16 Mar 2026 02:35:32 +0000
Message-ID: <500215.c4064677336@nixpkgs.nixlore.dev>
In-Reply-To: <500215@nixpkgs.nixlore.dev>
References: <500215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500215#issuecomment-4064677336
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500215`
Commit: [`541866d2cf538e3f909f26cbbde0764c04f685b7`](https://github.com/NixOS/nixpkgs/commit/541866d2cf538e3f909f26cbbde0764c04f685b7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/541866d2cf538e3f909f26cbbde0764c04f685b7..pull/500215/head))
Merge: [`c4bca22a34da00967538d000a51a02132e99ccf1`](https://github.com/NixOS/nixpkgs/commit/c4bca22a34da00967538d000a51a02132e99ccf1)

Logs: https://github.com/Amronos/nixpkgs-review-gha/actions/runs/23119549465

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500215-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/98sm6z5pg7aszngniicl0p9g592z5mpv-depthai-core-3.4.0 \
  /nix/store/ixm16i08ck01ms61skkkskb060kaag7f-depthai-data-3.4.0 \
  /nix/store/rrvnq41cq5s1y8xqxihwarsagisn26z9-xlink-0-unstable-2026-02-03 \
  /nix/store/xpb8anxlz67qcd4my3h39jvg1yxqn1yg-xlink-0-unstable-2026-02-03-share
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500215-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/zxdg0fwwi5jsfbm81kv89gr6ixrn660k-depthai-core-3.4.0 \
  /nix/store/4840hadvqgk3wzy100l1zb6300l3bmvv-depthai-data-3.4.0 \
  /nix/store/mvaf7n442byjhfzawajrq00lamvjszp3-xlink-0-unstable-2026-02-03 \
  /nix/store/h08434i84qgyg6f9dc7zd5z8j6qv56jx-xlink-0-unstable-2026-02-03-share
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-500215-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/kswl7hh740jzabdl7mpxc0fx8m151nqd-depthai-core-3.4.0 \
  /nix/store/z2k8cpngqd75c0wwr0dllm9vc48149qr-depthai-data-3.4.0 \
  /nix/store/bny0948aic2pzhxsyagad34hq19v6nv3-xlink-0-unstable-2026-02-03 \
  /nix/store/j7vy4w3q8z7rnis2fvqvcaniiz6li347-xlink-0-unstable-2026-02-03-share
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-500215-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/75n814al8daam7k24m5gfray4xqa6ikh-depthai-core-3.4.0 \
  /nix/store/gvmhz2hscyz1cf37b99916cr5zfsl3zx-depthai-data-3.4.0 \
  /nix/store/lmz29xxcjj2b3bpswlck1myq94bi2iv2-xlink-0-unstable-2026-02-03 \
  /nix/store/diqq9n2jlldys2gl4ma34fs39av842yn-xlink-0-unstable-2026-02-03-share
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- depthai-core
- depthai-data
- xlink
- xlink.share

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- depthai-core
- depthai-data
- xlink
- xlink.share

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- depthai-core
- depthai-data
- xlink
- xlink.share

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- depthai-core
- depthai-data
- xlink
- xlink.share
