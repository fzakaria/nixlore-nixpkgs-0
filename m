From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxyt: 0.0.7 -> 0.1.2
Date: Mon, 16 Nov 2026 21:41:37 +0000
Message-ID: <589121.c6930238858@nixpkgs.nixlore.dev>
In-Reply-To: <589121@nixpkgs.nixlore.dev>
References: <589121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589121#issuecomment-6930238858
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589121`
Commit: [`6abe16d7fa700742a73f39bfdabe4fbe1208075b`](https://github.com/NixOS/nixpkgs/commit/6abe16d7fa700742a73f39bfdabe4fbe1208075b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6abe16d7fa700742a73f39bfdabe4fbe1208075b..pull/589121/head))
Merge: [`fc6132388010eef9de0561def7f551357524d432`](https://github.com/NixOS/nixpkgs/commit/fc6132388010eef9de0561def7f551357524d432)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43956116212/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bn11vmf055qwv94rkwvr1gxs1w8q581n-proxyt-0.1.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nv155prlpd5735348w2kzz9j10qik0v6-proxyt-0.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- proxyt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- proxyt

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- proxyt
