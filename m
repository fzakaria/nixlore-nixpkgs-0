From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtfutil: 0.51.0 -> 0.51.1
Date: Sun, 29 Nov 2026 23:42:27 +0000
Message-ID: <595267.c7264664546@nixpkgs.nixlore.dev>
In-Reply-To: <595267@nixpkgs.nixlore.dev>
References: <595267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595267#issuecomment-7264664546
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595267`
Commit: [`9401eae808c488019945eda7b6c0464b700f7710`](https://github.com/NixOS/nixpkgs/commit/9401eae808c488019945eda7b6c0464b700f7710) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9401eae808c488019945eda7b6c0464b700f7710..pull/595267/head))
Merge: [`558f07ebf4c647914ad6ba3f36b25e9d986c90e8`](https://github.com/NixOS/nixpkgs/commit/558f07ebf4c647914ad6ba3f36b25e9d986c90e8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46324112329/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5c1yi2bxicc7j5gxvqjdfpppj08s9n6i-wtfutil-0.51.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fgfmm0b1djli000clk5sqywl249zsldz-wtfutil-0.51.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7gibhn0nzsaskf1h849mn7gl50sg4n2g-wtfutil-0.51.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wtfutil

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wtfutil

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wtfutil
