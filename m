From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mouseless: 0.2.0 -> 0.4.0
Date: Tue, 24 Nov 2026 04:49:20 +0000
Message-ID: <591851.c7122369309@nixpkgs.nixlore.dev>
In-Reply-To: <591851@nixpkgs.nixlore.dev>
References: <591851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591851#issuecomment-7122369309
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591851`
Commit: [`681b5fd7882928a556f08a9999ae3cb8b9b237e8`](https://github.com/NixOS/nixpkgs/commit/681b5fd7882928a556f08a9999ae3cb8b9b237e8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/681b5fd7882928a556f08a9999ae3cb8b9b237e8..pull/591851/head))
Merge: [`30b080fc17d2445aaa8b972828caa509252f19c0`](https://github.com/NixOS/nixpkgs/commit/30b080fc17d2445aaa8b972828caa509252f19c0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45328747794/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7qql8nxlgk6s64nsqfrjv2rbkz7jyizn-mouseless-0.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mouseless

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mouseless
