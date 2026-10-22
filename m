From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-language-server: 2.8.0 -> 2.10.0
Date: Thu, 22 Oct 2026 00:24:16 +0000
Message-ID: <567030.c6329614755@nixpkgs.nixlore.dev>
In-Reply-To: <567030@nixpkgs.nixlore.dev>
References: <567030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567030#issuecomment-6329614755
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567030`
Commit: [`7c907f887bebd4250726c5a7ecd06843af5dfef3`](https://github.com/NixOS/nixpkgs/commit/7c907f887bebd4250726c5a7ecd06843af5dfef3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7c907f887bebd4250726c5a7ecd06843af5dfef3..pull/567030/head))
Merge: [`b253fd6cb3e20587db104ebfd4a90f058de6c137`](https://github.com/NixOS/nixpkgs/commit/b253fd6cb3e20587db104ebfd4a90f058de6c137)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39699018282/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lx3n5sipi89n632yq66kwj7iq3j3x9rb-elm-language-server-2.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cdd1znxarr450v0isdb0x5dr3hl87i1n-elm-language-server-2.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ykrvki08c359p2mljq4hrws9kck8fkfb-elm-language-server-2.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- elmPackages.elm-language-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- elmPackages.elm-language-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- elmPackages.elm-language-server
