From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ersatztv: 26.11.6 -> 26.14.0
Date: Fri, 27 Nov 2026 22:52:16 +0000
Message-ID: <594296.c7229685132@nixpkgs.nixlore.dev>
In-Reply-To: <594296@nixpkgs.nixlore.dev>
References: <594296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594296#issuecomment-7229685132
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594296`
Commit: [`09557243c71562835a437a9da31cf839284f9970`](https://github.com/NixOS/nixpkgs/commit/09557243c71562835a437a9da31cf839284f9970) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/09557243c71562835a437a9da31cf839284f9970..pull/594296/head))
Merge: [`91be0dcc085e05dfa773479fff2569db24361edd`](https://github.com/NixOS/nixpkgs/commit/91be0dcc085e05dfa773479fff2569db24361edd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46076750594/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7agw2dl72vic7ck0535jz0fb4ddz8p4a-ersatztv-26.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r0hhfajzgir7n8dn1bprhiz4492dahjf-ersatztv-26.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ersatztv

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ersatztv

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ersatztv
