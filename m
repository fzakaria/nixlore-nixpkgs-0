From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stashcat: 6.55.0 -> 6.56.0
Date: Tue, 20 Oct 2026 02:29:51 +0000
Message-ID: <575141.c6281936028@nixpkgs.nixlore.dev>
In-Reply-To: <575141@nixpkgs.nixlore.dev>
References: <575141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575141#issuecomment-6281936028
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575141`
Commit: [`8c682106130bee74ea2b77ca65d3d3508ddd551c`](https://github.com/NixOS/nixpkgs/commit/8c682106130bee74ea2b77ca65d3d3508ddd551c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8c682106130bee74ea2b77ca65d3d3508ddd551c..pull/575141/head))
Merge: [`d8495fa74b61b661b20fd6dbaa8170ed851153e5`](https://github.com/NixOS/nixpkgs/commit/d8495fa74b61b661b20fd6dbaa8170ed851153e5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39358684081/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4cpg9alybvb26mvgl66v9vm7iyq4vqx4-stashcat-6.56.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stashcat

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
