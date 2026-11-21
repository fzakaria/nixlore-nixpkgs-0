From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitify: 7.10.0 -> 8.2.0
Date: Sat, 21 Nov 2026 23:28:07 +0000
Message-ID: <591130.c7070893390@nixpkgs.nixlore.dev>
In-Reply-To: <591130@nixpkgs.nixlore.dev>
References: <591130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591130#issuecomment-7070893390
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591130`
Commit: [`813d5c6a08056c4702abdc441ffe480c093556e6`](https://github.com/NixOS/nixpkgs/commit/813d5c6a08056c4702abdc441ffe480c093556e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/813d5c6a08056c4702abdc441ffe480c093556e6..pull/591130/head))
Merge: [`c0357597167325e59a3c3e1a06f1996b35c6f646`](https://github.com/NixOS/nixpkgs/commit/c0357597167325e59a3c3e1a06f1996b35c6f646)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44960936963/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b530dji5fc8pgdm62j239agkhx08r235-gitify-8.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qfc3ar0xifgc7jzx5a2jnsrkm3wjd7ba-gitify-8.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitify

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitify

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gitify
