From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] officecli: 1.0.146 -> 1.0.160
Date: Thu, 22 Oct 2026 21:23:47 +0000
Message-ID: <562539.c6351628239@nixpkgs.nixlore.dev>
In-Reply-To: <562539@nixpkgs.nixlore.dev>
References: <562539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562539#issuecomment-6351628239
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562539`
Commit: [`d2a359fa617db7fa168f5a0fede83041ef5c612d`](https://github.com/NixOS/nixpkgs/commit/d2a359fa617db7fa168f5a0fede83041ef5c612d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d2a359fa617db7fa168f5a0fede83041ef5c612d..pull/562539/head))
Merge: [`2d7e69eadb2ec658701a365fc1a83b696ad6833b`](https://github.com/NixOS/nixpkgs/commit/2d7e69eadb2ec658701a365fc1a83b696ad6833b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39831815947/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b8hcb78f42idqncnvsxyp7v8wsdfbsqj-officecli-1.0.157
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1x90klkn06i8dqyx37ypgfd74dlnpiqx-officecli-1.0.157
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- officecli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- officecli

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- officecli
