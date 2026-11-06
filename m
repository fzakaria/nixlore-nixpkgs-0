From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exabgp: 5.0.1 -> 5.0.13
Date: Fri, 06 Nov 2026 10:28:31 +0000
Message-ID: <436553.c6682717592@nixpkgs.nixlore.dev>
In-Reply-To: <436553@nixpkgs.nixlore.dev>
References: <436553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436553#issuecomment-6682717592
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 436553`
Commit: [`aeacc63b7a3b728cb913cb77a9ea6b64ad4037f4`](https://github.com/NixOS/nixpkgs/commit/aeacc63b7a3b728cb913cb77a9ea6b64ad4037f4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aeacc63b7a3b728cb913cb77a9ea6b64ad4037f4..pull/436553/head))
Merge: [`376a407f98295d7976ea471e7efa0d44a4f771f7`](https://github.com/NixOS/nixpkgs/commit/376a407f98295d7976ea471e7efa0d44a4f771f7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42194153312/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0pd2hzbf8aar7rq4hjgay210cxg8ibsg-exabgp-5.0.13 \
  /nix/store/rahnpgishp7hd4rq9qk1m8gkpvhmi8r3-exabgp-5.0.13-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gwk6gw0fkhni8gb9mbhrwraa2zv8qv0a-exabgp-5.0.13-dist \
  /nix/store/qnwjlq2cc7qlwsb79lalc36zvxs5lxai-exabgp-5.0.13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mc7s480ix1njcs238ahbgna97zdpzwgn-exabgp-5.0.13-dist \
  /nix/store/qillckhqppbdfa3fsz673xnnfh6g40nl-exabgp-5.0.13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- exabgp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- exabgp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- exabgp
