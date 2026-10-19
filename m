From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavelog: 3.2.3 -> 3.2.4
Date: Mon, 19 Oct 2026 22:26:29 +0000
Message-ID: <575558.c6278734794@nixpkgs.nixlore.dev>
In-Reply-To: <575558@nixpkgs.nixlore.dev>
References: <575558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575558#issuecomment-6278734794
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575558`
Commit: [`99b006bdacd11948fbdb09c7a2d7f589606d81f9`](https://github.com/NixOS/nixpkgs/commit/99b006bdacd11948fbdb09c7a2d7f589606d81f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99b006bdacd11948fbdb09c7a2d7f589606d81f9..pull/575558/head))
Merge: [`65b2549fc3b778c247494b6290fec675adaaa222`](https://github.com/NixOS/nixpkgs/commit/65b2549fc3b778c247494b6290fec675adaaa222)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39334356352/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/il43vcm5adm2h8ryfh37rzl8xw2pxaqc-wavelog-3.2.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ry7rv0wi1p0rqz7qaj9kch364q2yb6k2-wavelog-3.2.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f2kq5i7giyczdkx6w38l53fz9w6nl1gr-wavelog-3.2.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wavelog

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wavelog

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wavelog
