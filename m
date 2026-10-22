From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sipexer: 2.0.0 -> 2.1.0
Date: Thu, 22 Oct 2026 15:39:10 +0000
Message-ID: <564147.c6344781177@nixpkgs.nixlore.dev>
In-Reply-To: <564147@nixpkgs.nixlore.dev>
References: <564147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564147#issuecomment-6344781177
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 564147`
Commit: [`48fd5bca659fe062eb57a67ccffe90801533db00`](https://github.com/NixOS/nixpkgs/commit/48fd5bca659fe062eb57a67ccffe90801533db00) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/48fd5bca659fe062eb57a67ccffe90801533db00..pull/564147/head))
Merge: [`5d586b49e98b3a96f04b7f77031c580515361619`](https://github.com/NixOS/nixpkgs/commit/5d586b49e98b3a96f04b7f77031c580515361619)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39804254405/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/73ab2wkil8pw5h0shs7rq8g8k41v0lgn-sipexer-2.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2bxjxras6w22987zg8i7sv7lk3826mkp-sipexer-2.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sipexer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sipexer

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- sipexer
