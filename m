From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvisor: 20260406.0 -> 20261116.0
Date: Sun, 22 Nov 2026 08:10:52 +0000
Message-ID: <591592.c7076358881@nixpkgs.nixlore.dev>
In-Reply-To: <591592@nixpkgs.nixlore.dev>
References: <591592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591592#issuecomment-7076358881
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591592`
Commit: [`559d8898c3c755b13da58160959f250bd8c63bf3`](https://github.com/NixOS/nixpkgs/commit/559d8898c3c755b13da58160959f250bd8c63bf3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/559d8898c3c755b13da58160959f250bd8c63bf3..pull/591592/head))
Merge: [`967552049939531aa5895b36f223c468884a7d5a`](https://github.com/NixOS/nixpkgs/commit/967552049939531aa5895b36f223c468884a7d5a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45000696453/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3bc98jmc9d3mpzinbxvkxm78yqnvhj55-gvisor-20261116.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gblrx1kl81n8ij7sxv3xzcac9jj3mj6d-gvisor-20261116.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gvisor

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gvisor
