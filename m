From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nco: 5.4.0 -> 5.4.2
Date: Mon, 19 Oct 2026 09:31:33 +0000
Message-ID: <575853.c6264104595@nixpkgs.nixlore.dev>
In-Reply-To: <575853@nixpkgs.nixlore.dev>
References: <575853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575853#issuecomment-6264104595
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575853`
Commit: [`42d988779833fe2e969fb4cd3ced01e38d4874aa`](https://github.com/NixOS/nixpkgs/commit/42d988779833fe2e969fb4cd3ced01e38d4874aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/42d988779833fe2e969fb4cd3ced01e38d4874aa..pull/575853/head))
Merge: [`51ddbfa74abaa90d5217c2c633857b80b6bca40b`](https://github.com/NixOS/nixpkgs/commit/51ddbfa74abaa90d5217c2c633857b80b6bca40b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39230198392/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/znc2wv0jf4m0xbq8labsr49z90s4w3ks-nco-5.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/10qaw3pbk0qvcnvkiys5a8abxzcxrk8w-nco-5.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nco

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nco

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
