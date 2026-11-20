From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstar: 2026.10.25 -> 2026.11.15
Date: Fri, 20 Nov 2026 22:13:30 +0000
Message-ID: <590668.c7051882851@nixpkgs.nixlore.dev>
In-Reply-To: <590668@nixpkgs.nixlore.dev>
References: <590668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590668#issuecomment-7051882851
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590668`
Commit: [`d01b993e05bf8f4861093a7dba74f67ade64c578`](https://github.com/NixOS/nixpkgs/commit/d01b993e05bf8f4861093a7dba74f67ade64c578) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d01b993e05bf8f4861093a7dba74f67ade64c578..pull/590668/head))
Merge: [`ed42dce7f7969392dbfde60e19edc43c814452d7`](https://github.com/NixOS/nixpkgs/commit/ed42dce7f7969392dbfde60e19edc43c814452d7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44823213127/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1wpbaiqjqdwrz46ggcgsdk5l9q6h2981-ocaml5.4.1-fstar-2026.11.15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fstar

---
### `aarch64-linux`

  :x: 1 package failed to build:

- fstar

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- fstar
