From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unpoller: 5.5.1 -> 5.6.2
Date: Mon, 19 Oct 2026 22:22:47 +0000
Message-ID: <575544.c6278670771@nixpkgs.nixlore.dev>
In-Reply-To: <575544@nixpkgs.nixlore.dev>
References: <575544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575544#issuecomment-6278670771
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ebb873b`](https://github.com/Defelo/nixpkgs-review-gha/commit/ebb873b555f990c1b2fc62003aaa9a218712efac))

Command: `nixpkgs-review pr 575544`
Commit: [`10a0c8af4ced19d61baa113a0971c3acc865fe5b`](https://github.com/NixOS/nixpkgs/commit/10a0c8af4ced19d61baa113a0971c3acc865fe5b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/10a0c8af4ced19d61baa113a0971c3acc865fe5b..pull/575544/head))
Merge: [`da6d502d5105b70a2b5df49905f51294a8e6ee37`](https://github.com/NixOS/nixpkgs/commit/da6d502d5105b70a2b5df49905f51294a8e6ee37)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39333629182/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/df3wdkhnsvzh39miwxvsrh0kqnmqn4mv-unpoller-5.6.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wczqlsiyn3v45ny6m5hxlfk232n89js8-unpoller-5.6.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- unpoller

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- unpoller

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- unpoller
