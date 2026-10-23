From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinfoil-cli: 0.14.7 -> 0.18.5
Date: Fri, 23 Oct 2026 06:38:33 +0000
Message-ID: <555984.c6359073531@nixpkgs.nixlore.dev>
In-Reply-To: <555984@nixpkgs.nixlore.dev>
References: <555984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555984#issuecomment-6359073531
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 555984`
Commit: [`7626906d9cc8b113cfe16090410345b214084fda`](https://github.com/NixOS/nixpkgs/commit/7626906d9cc8b113cfe16090410345b214084fda) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7626906d9cc8b113cfe16090410345b214084fda..pull/555984/head))
Merge: [`4ef1f049dace2421443c2777f7ae9e6c03228c4b`](https://github.com/NixOS/nixpkgs/commit/4ef1f049dace2421443c2777f7ae9e6c03228c4b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39912298906/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0nxjg94q204xbmmqpx7wc7pv82kg5ia2-tinfoil-cli-0.18.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wknr1dyaa53q441z9i0y6sd68nq6hsg8-tinfoil-cli-0.18.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tinfoil-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tinfoil-cli

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- tinfoil-cli
