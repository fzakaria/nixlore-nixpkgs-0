From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamenetworkingsockets: 1.4.1 -> 1.6.1
Date: Sun, 25 Oct 2026 16:17:30 +0000
Message-ID: <514541.c6400051723@nixpkgs.nixlore.dev>
In-Reply-To: <514541@nixpkgs.nixlore.dev>
References: <514541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514541#issuecomment-6400051723
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 514541`
Commit: [`0167314faf7b9f2aa773af554a258c2f62a7daeb`](https://github.com/NixOS/nixpkgs/commit/0167314faf7b9f2aa773af554a258c2f62a7daeb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0167314faf7b9f2aa773af554a258c2f62a7daeb..pull/514541/head))
Merge: [`958d1c1e2eada50d83cf1c2f7e3c6e5b229342f1`](https://github.com/NixOS/nixpkgs/commit/958d1c1e2eada50d83cf1c2f7e3c6e5b229342f1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40210599079/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s6m137c5iv32xgk8g46izhh7sb0wii00-opensoldat-1.8-unstable-2025-10-16 \
  /nix/store/rqsb1bpsgd52wch1l9930d8lvcjh1xr3-GameNetworkingSockets-1.6.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i7mjrxjf7vddm9h4wqmlddwrbmlqdl7b-GameNetworkingSockets-1.6.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jbiq6cvy4n9p5i20y2rvzaaz298n6sh7-GameNetworkingSockets-1.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- gamenetworkingsockets
- opensoldat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gamenetworkingsockets

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gamenetworkingsockets
