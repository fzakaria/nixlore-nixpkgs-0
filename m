From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.communications: 1.2.7 -> 1.2.8
Date: Fri, 06 Nov 2026 01:40:39 +0000
Message-ID: <583682.c6674521737@nixpkgs.nixlore.dev>
In-Reply-To: <583682@nixpkgs.nixlore.dev>
References: <583682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583682#issuecomment-6674521737
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583682`
Commit: [`afcfed99112105ab08ec1cf505aa611ea997ec46`](https://github.com/NixOS/nixpkgs/commit/afcfed99112105ab08ec1cf505aa611ea997ec46) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/afcfed99112105ab08ec1cf505aa611ea997ec46..pull/583682/head))
Merge: [`ddf4a5d10293da36772fae73ce918e8fc0224072`](https://github.com/NixOS/nixpkgs/commit/ddf4a5d10293da36772fae73ce918e8fc0224072)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42144516863/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lz4jb6r5a4kjsijnsvrzg6wdjrwmzawf-octave-11.3.0-communications-1.2.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0rfkrm5absjw58hwsg5llm7pbxzn0pih-octave-11.3.0-communications-1.2.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/spx7mzpgzygvxc87b8slvxsp18qkjx7z-octave-11.3.0-communications-1.2.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- octavePackages.communications

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- octavePackages.communications

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- octavePackages.communications
