From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bigloo: 4.7a -> 4.7b
Date: Wed, 21 Oct 2026 04:05:18 +0000
Message-ID: <570959.c6307766288@nixpkgs.nixlore.dev>
In-Reply-To: <570959@nixpkgs.nixlore.dev>
References: <570959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570959#issuecomment-6307766288
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570959`
Commit: [`117cbafc5f047e971b59e45cf212fbb26e0e75d7`](https://github.com/NixOS/nixpkgs/commit/117cbafc5f047e971b59e45cf212fbb26e0e75d7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/117cbafc5f047e971b59e45cf212fbb26e0e75d7..pull/570959/head))
Merge: [`78c4ad26d8b079d26adaeba15f9f198cc996f081`](https://github.com/NixOS/nixpkgs/commit/78c4ad26d8b079d26adaeba15f9f198cc996f081)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39540620768/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kd5i9kgc8ba6qzbz2vdc3qsi4m8bs6h9-bigloo-4.7b
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ry6z956aly3xhx32krydrr2zw0w3xjkd-bigloo-4.7b
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bigloo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bigloo

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
