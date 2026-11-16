From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubevela: 1.11.0 -> 1.11.1
Date: Mon, 16 Nov 2026 21:21:01 +0000
Message-ID: <589152.c6929727318@nixpkgs.nixlore.dev>
In-Reply-To: <589152@nixpkgs.nixlore.dev>
References: <589152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589152#issuecomment-6929727318
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589152`
Commit: [`eb783dc24b523ae4acf4116706cfad1e4b255c9b`](https://github.com/NixOS/nixpkgs/commit/eb783dc24b523ae4acf4116706cfad1e4b255c9b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eb783dc24b523ae4acf4116706cfad1e4b255c9b..pull/589152/head))
Merge: [`98a7f3616a3e3ae7fcb30486036044986e36037f`](https://github.com/NixOS/nixpkgs/commit/98a7f3616a3e3ae7fcb30486036044986e36037f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43954927978/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c6xgyggl0my0jm5ccj2bk1ly3fpy1zn3-kubevela-1.11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5sb0sk6d4hlkjx8iwx4mq65cmzfhcc7v-kubevela-1.11.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nfwqm7924ril1ys3lrw4fhcmjs155vpc-kubevela-1.11.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubevela

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubevela

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kubevela
