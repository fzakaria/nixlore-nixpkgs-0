From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cherry-studio: 2.2.3 -> 2.2.5
Date: Mon, 30 Nov 2026 09:53:13 +0000
Message-ID: <595449.c7274819841@nixpkgs.nixlore.dev>
In-Reply-To: <595449@nixpkgs.nixlore.dev>
References: <595449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595449#issuecomment-7274819841
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595449`
Commit: [`fce89f4b0d451a9e63adc7ebfd20b81332db042d`](https://github.com/NixOS/nixpkgs/commit/fce89f4b0d451a9e63adc7ebfd20b81332db042d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fce89f4b0d451a9e63adc7ebfd20b81332db042d..pull/595449/head))
Merge: [`c831434a6ae374a5abcd8eaaa92210db50bcb939`](https://github.com/NixOS/nixpkgs/commit/c831434a6ae374a5abcd8eaaa92210db50bcb939)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46384457498/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mxcpasy64xdngrqclzdyil5rqn3rjb4f-cherry-studio-2.2.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wyn1f47k7h775x1k1xcihvs96rlppjj8-cherry-studio-2.2.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dvnvgxli11hiy67z8b49r2whd6ikfbl6-cherry-studio-2.2.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cherry-studio

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cherry-studio

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cherry-studio
