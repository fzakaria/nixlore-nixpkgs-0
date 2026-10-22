From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metee: 6.2.5 -> 6.2.6
Date: Thu, 22 Oct 2026 08:47:44 +0000
Message-ID: <565884.c6336669532@nixpkgs.nixlore.dev>
In-Reply-To: <565884@nixpkgs.nixlore.dev>
References: <565884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565884#issuecomment-6336669532
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 565884`
Commit: [`f7e197bc79006db24cc5a4726c027497d7093f12`](https://github.com/NixOS/nixpkgs/commit/f7e197bc79006db24cc5a4726c027497d7093f12) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7e197bc79006db24cc5a4726c027497d7093f12..pull/565884/head))
Merge: [`a66fefc5e5825e8f07ca747f2ac1ea0c74bf39be`](https://github.com/NixOS/nixpkgs/commit/a66fefc5e5825e8f07ca747f2ac1ea0c74bf39be)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39749872075/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h2b7g9fsvgx3gb2fscmwqc9gjh6azsax-metee-6.2.6 \
  /nix/store/afja5wxjajzcb63pbg7p2w9r7yvcjw24-igsc-1.3.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6jf3sjba0mik8dks0af55k51yhdbwbin-metee-6.2.6 \
  /nix/store/71ba4rky1pi8vlh3c04b96b6zyw3af63-igsc-1.3.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- metee
- igsc

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- metee
- igsc

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
