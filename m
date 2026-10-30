From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slackdump: 4.5.0 -> 4.5.4
Date: Fri, 30 Oct 2026 12:07:37 +0000
Message-ID: <578890.c6522389568@nixpkgs.nixlore.dev>
In-Reply-To: <578890@nixpkgs.nixlore.dev>
References: <578890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578890#issuecomment-6522389568
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578890`
Commit: [`0f024e8fa4e163b450626bd8dd79b39da6eb413c`](https://github.com/NixOS/nixpkgs/commit/0f024e8fa4e163b450626bd8dd79b39da6eb413c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f024e8fa4e163b450626bd8dd79b39da6eb413c..pull/578890/head))
Merge: [`8414151d041d9ea2a63fe28c5d4a3428ccddfe40`](https://github.com/NixOS/nixpkgs/commit/8414151d041d9ea2a63fe28c5d4a3428ccddfe40)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41050585319/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4a4z673s4x8cbfgfhmab0cmywa9dvdx6-slackdump-4.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1za07xzkjidqqm70w5p6n62wigr6r474-slackdump-4.5.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a6j8g40yhw44235m29cx1dykqvdsd5bb-slackdump-4.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- slackdump

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- slackdump

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- slackdump
