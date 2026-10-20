From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bine: init at 0.10.2
Date: Tue, 20 Oct 2026 01:58:04 +0000
Message-ID: <504918.c6281537810@nixpkgs.nixlore.dev>
In-Reply-To: <504918@nixpkgs.nixlore.dev>
References: <504918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504918#issuecomment-6281537810
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 504918`
Commit: [`d0609b03d871b06d3739abe00ec146b8a6f92dc8`](https://github.com/NixOS/nixpkgs/commit/d0609b03d871b06d3739abe00ec146b8a6f92dc8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d0609b03d871b06d3739abe00ec146b8a6f92dc8..pull/504918/head))
Merge: [`d44a351b21c4a052424740d7a3da10daacc7e383`](https://github.com/NixOS/nixpkgs/commit/d44a351b21c4a052424740d7a3da10daacc7e383)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39355410279/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6iicsxkwkacdn4b9r0f5s3ydri8d7xd2-bine-0.10.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6z3ywwx1kicx348b199y5bjilz3psdy9-bine-0.10.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/27dpdnsnygsilp6n9jhrwh4as5xs9yzp-bine-0.10.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bine

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bine

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bine
