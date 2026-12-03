From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pffft: 1.3.1 -> 1.3.2
Date: Thu, 03 Dec 2026 09:47:57 +0000
Message-ID: <596926.c7374261764@nixpkgs.nixlore.dev>
In-Reply-To: <596926@nixpkgs.nixlore.dev>
References: <596926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596926#issuecomment-7374261764
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6c44435`](https://github.com/Defelo/nixpkgs-review-gha/commit/6c44435108bc2248e80d85effc2071e00292c861))

Command: `nixpkgs-review pr 596926`
Commit: [`24961cf16345ad6ed3fb4eb08f6d0de2f896561b`](https://github.com/NixOS/nixpkgs/commit/24961cf16345ad6ed3fb4eb08f6d0de2f896561b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24961cf16345ad6ed3fb4eb08f6d0de2f896561b..pull/596926/head))
Merge: [`a59db3ac91da465c09e26fc0df315e16cc62ec64`](https://github.com/NixOS/nixpkgs/commit/a59db3ac91da465c09e26fc0df315e16cc62ec64)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47077976682/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6lr8fpvjsy8v91819s91dhh7gdhsdhvs-pffft-1.3.2
```
---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- hobbits

  :white_check_mark: 1 package built:

- pffft
