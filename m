From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mprisence: 1.8.8 -> 1.9.0
Date: Wed, 21 Oct 2026 04:09:29 +0000
Message-ID: <570911.c6307817589@nixpkgs.nixlore.dev>
In-Reply-To: <570911@nixpkgs.nixlore.dev>
References: <570911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570911#issuecomment-6307817589
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570911`
Commit: [`5e4c48063c3e7ce1a961293bc029ad18209a512c`](https://github.com/NixOS/nixpkgs/commit/5e4c48063c3e7ce1a961293bc029ad18209a512c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e4c48063c3e7ce1a961293bc029ad18209a512c..pull/570911/head))
Merge: [`de76860c43f8e15c4ecccacaf21f249c4963ec37`](https://github.com/NixOS/nixpkgs/commit/de76860c43f8e15c4ecccacaf21f249c4963ec37)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39541268192/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/madbfyrshp6vjgdz2yzixi4cyzdxy2wr-mprisence-1.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/78zgkkf09f7wnnid32ig26ww8qwjlvj3-mprisence-1.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/319fvglp296s43i3g5k7s94z23ry5i57-mprisence-1.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mprisence

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mprisence

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mprisence
