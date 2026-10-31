From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sharing: 1.2.2 -> 1.4.0
Date: Sat, 31 Oct 2026 00:16:06 +0000
Message-ID: <535223.c6536344157@nixpkgs.nixlore.dev>
In-Reply-To: <535223@nixpkgs.nixlore.dev>
References: <535223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535223#issuecomment-6536344157
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 535223 --eval local`
Commit: [`280ed2fae9aab76e6e4c67c0dd52a762baf2fd6a`](https://github.com/NixOS/nixpkgs/commit/280ed2fae9aab76e6e4c67c0dd52a762baf2fd6a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/280ed2fae9aab76e6e4c67c0dd52a762baf2fd6a..pull/535223/head))
Merge: [`b6a112cd33da532cd741196e4cc20ab2911efbb1`](https://github.com/NixOS/nixpkgs/commit/b6a112cd33da532cd741196e4cc20ab2911efbb1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41145507421/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qg3zqwfnpd7rsr207z9p4bh4i7maqw2p-sharing-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/il8n4b7ki214dl96v381aii3bnsd7rj5-sharing-1.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i0a54lzn21yl1hxhjlfpnlj4cdi46p99-sharing-1.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sharing

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sharing

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sharing
