From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-x: 2026.08.31 -> 2026.10.01
Date: Wed, 21 Oct 2026 05:19:01 +0000
Message-ID: <570798.c6308679308@nixpkgs.nixlore.dev>
In-Reply-To: <570798@nixpkgs.nixlore.dev>
References: <570798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570798#issuecomment-6308679308
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570798`
Commit: [`42d3825a75d4266f6515aa5a51aee8d83a07cd35`](https://github.com/NixOS/nixpkgs/commit/42d3825a75d4266f6515aa5a51aee8d83a07cd35) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/42d3825a75d4266f6515aa5a51aee8d83a07cd35..pull/570798/head))
Merge: [`00a3a624b996b352e52530540cc273a36d5a4381`](https://github.com/NixOS/nixpkgs/commit/00a3a624b996b352e52530540cc273a36d5a4381)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39547825146/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vp856s5vf196nph6ylr5diqxvaw1mxc9-dosbox-x-2026.10.01
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qx9530p1wldfz2lra9nk898lzwxdhv6r-dosbox-x-2026.10.01
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vfir8nkf7hs7jyijss4qz5fn6mnkklkz-dosbox-x-2026.10.01
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dosbox-x

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dosbox-x

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dosbox-x
