From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oci-cli: 3.96.0 -> 3.96.3
Date: Sun, 22 Nov 2026 21:16:13 +0000
Message-ID: <591628.c7085920778@nixpkgs.nixlore.dev>
In-Reply-To: <591628@nixpkgs.nixlore.dev>
References: <591628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591628#issuecomment-7085920778
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591628`
Commit: [`148437790a7b94f31e603c241f9572ccdeb68dc6`](https://github.com/NixOS/nixpkgs/commit/148437790a7b94f31e603c241f9572ccdeb68dc6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/148437790a7b94f31e603c241f9572ccdeb68dc6..pull/591628/head))
Merge: [`d1dc8406248fd11123463c402d585b5821c92834`](https://github.com/NixOS/nixpkgs/commit/d1dc8406248fd11123463c402d585b5821c92834)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45070420650/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vpkl6kab44qbzzq70al84i3c5sp48mxm-oci-cli-3.96.3 \
  /nix/store/h4zi80g7bgmjs90vqc9kqn9hqdkx5vpc-oci-cli-3.96.3-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1svlzw821zi6naz7s6dzrs14dzhb77r5-oci-cli-3.96.3-dist \
  /nix/store/zx1v92gvg23dm3s1sh5ka0rrkzgymi16-oci-cli-3.96.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4h8ar8icq8jy2sf23w4c4lk3wyma2zwy-oci-cli-3.96.3-dist \
  /nix/store/16yzzq39hfcsrgcxrri6rvylvkbf9fvj-oci-cli-3.96.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- oci-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- oci-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- oci-cli
