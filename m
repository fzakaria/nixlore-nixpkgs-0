From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 12:55:56 +0000
Message-ID: <591060.c7379059706@nixpkgs.nixlore.dev>
In-Reply-To: <591060@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#issuecomment-7379059706
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6c44435`](https://github.com/Defelo/nixpkgs-review-gha/commit/6c44435108bc2248e80d85effc2071e00292c861))

Command: `nixpkgs-review pr 591060`
Commit: [`a4310d72654712258e72d2e2956742e9d629e016`](https://github.com/NixOS/nixpkgs/commit/a4310d72654712258e72d2e2956742e9d629e016) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a4310d72654712258e72d2e2956742e9d629e016..pull/591060/head))
Merge: [`928b2e92894b5c6f38cba63d0f2e52a40fd796f4`](https://github.com/NixOS/nixpkgs/commit/928b2e92894b5c6f38cba63d0f2e52a40fd796f4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47074934243/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jaxy6jqkvfsc4mzr9ficss0xndms3r24-ghc-6.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- haskell.compiler.ghc622Bootstrap

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
