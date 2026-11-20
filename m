From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xprintidle: 0.3.0 -> 0.4.0
Date: Fri, 20 Nov 2026 20:35:02 +0000
Message-ID: <590841.c7049999622@nixpkgs.nixlore.dev>
In-Reply-To: <590841@nixpkgs.nixlore.dev>
References: <590841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590841#issuecomment-7049999622
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590841`
Commit: [`81f1cf20ff0e6e0a22b06245d2409e0a4f413ed0`](https://github.com/NixOS/nixpkgs/commit/81f1cf20ff0e6e0a22b06245d2409e0a4f413ed0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/81f1cf20ff0e6e0a22b06245d2409e0a4f413ed0..pull/590841/head))
Merge: [`5d163cd79bdb9fa799ebe5bc29fb50faedda09bd`](https://github.com/NixOS/nixpkgs/commit/5d163cd79bdb9fa799ebe5bc29fb50faedda09bd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44812353888/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hcx709f2yfpi8b8svgmgpnd3g6490kwd-safeeyes-3.5.0-dist \
  /nix/store/s67ahhn1kbd0cr9xi4pq0c3ps9xf1mkm-safeeyes-3.5.0 \
  /nix/store/m1pnnfzzbisd4gcfqpi773cxyyjicsa2-xprintidle-0.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mg3q58wdl7mpnib75m89f66drsn4j7z7-safeeyes-3.5.0-dist \
  /nix/store/7a18d4lsiwpgn3b4mira4nf3777lk6n4-safeeyes-3.5.0 \
  /nix/store/mqy4acvrp5kvzv6yf83hwyf1gapm3yly-xprintidle-0.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- xprintidle
- safeeyes

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- xprintidle
- safeeyes
