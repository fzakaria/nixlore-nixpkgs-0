From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnote: 50.1 -> 51.0
Date: Thu, 22 Oct 2026 16:46:20 +0000
Message-ID: <563846.c6346157512@nixpkgs.nixlore.dev>
In-Reply-To: <563846@nixpkgs.nixlore.dev>
References: <563846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563846#issuecomment-6346157512
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563846`
Commit: [`a71bf0c2c5c196696dfa289d6c9c406f515c4819`](https://github.com/NixOS/nixpkgs/commit/a71bf0c2c5c196696dfa289d6c9c406f515c4819) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a71bf0c2c5c196696dfa289d6c9c406f515c4819..pull/563846/head))
Merge: [`34977c55e38a6be36da4c922f7c48544fe0fe21b`](https://github.com/NixOS/nixpkgs/commit/34977c55e38a6be36da4c922f7c48544fe0fe21b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39811315191/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/966c0204r4vgiiwbx1r7nl8axqn9s0zg-gnote-51.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lz7hmncx00v322mwqgnzkqp66z3nib96-gnote-51.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gnote

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gnote

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
