From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amiberry: 8.3.0 -> 8.4.2
Date: Fri, 23 Oct 2026 17:21:30 +0000
Message-ID: <573029.c6370667160@nixpkgs.nixlore.dev>
In-Reply-To: <573029@nixpkgs.nixlore.dev>
References: <573029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573029#issuecomment-6370667160
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 573029`
Commit: [`0be9e407f720370bac3f6121246b5e6fa4e446e9`](https://github.com/NixOS/nixpkgs/commit/0be9e407f720370bac3f6121246b5e6fa4e446e9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0be9e407f720370bac3f6121246b5e6fa4e446e9..pull/573029/head))
Merge: [`3160d4400b3bf663a1629b6a786b1a8c41e08c22`](https://github.com/NixOS/nixpkgs/commit/3160d4400b3bf663a1629b6a786b1a8c41e08c22)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39993298865/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4vblykwxkdv3d1hq0a5c1i5n6njspays-amiberry-8.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s523wrzbs0zfz5216msgcx11zaqc8z3i-amiberry-8.4.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- amiberry

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- amiberry

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
