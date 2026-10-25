From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_7: 3.7.2 -> 3.7.3
Date: Sun, 25 Oct 2026 10:26:25 +0000
Message-ID: <577613.c6396488759@nixpkgs.nixlore.dev>
In-Reply-To: <577613@nixpkgs.nixlore.dev>
References: <577613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577613#issuecomment-6396488759
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577613`
Commit: [`2b138d5075649f2928af11fd63d07a765bef8ebc`](https://github.com/NixOS/nixpkgs/commit/2b138d5075649f2928af11fd63d07a765bef8ebc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2b138d5075649f2928af11fd63d07a765bef8ebc..pull/577613/head))
Merge: [`2f31d7af915de783f23e7d167afbf87a2e21b4a1`](https://github.com/NixOS/nixpkgs/commit/2f31d7af915de783f23e7d167afbf87a2e21b4a1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40184082674/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rkrz345wclryvs4r7hhsagdy42iqbr8p-etcd-3.7.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4pwhphd442hsbckbcs29qgggan5kpxv3-etcd-3.7.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/acx093c9lwfijslhqxr9y47s5l80hi85-etcd-3.7.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- etcd (etcd_3_7)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- etcd (etcd_3_7)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- etcd (etcd_3_7)
