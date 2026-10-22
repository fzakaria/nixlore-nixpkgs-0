From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snd: 26.6 -> 26.8
Date: Thu, 22 Oct 2026 21:01:54 +0000
Message-ID: <561777.c6351230248@nixpkgs.nixlore.dev>
In-Reply-To: <561777@nixpkgs.nixlore.dev>
References: <561777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561777#issuecomment-6351230248
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561777`
Commit: [`c8f5d0a99d0809eb124ac465337fa18aaaba90d4`](https://github.com/NixOS/nixpkgs/commit/c8f5d0a99d0809eb124ac465337fa18aaaba90d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c8f5d0a99d0809eb124ac465337fa18aaaba90d4..pull/561777/head))
Merge: [`560cdea1a5b68790561c9e8a9c215e44ce40a478`](https://github.com/NixOS/nixpkgs/commit/560cdea1a5b68790561c9e8a9c215e44ce40a478)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39849408327/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i4d6ymn7nwjmhczydpkavir44l2iy0d2-snd-26.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h7604p6l9m5ywj1xx1v74fcxq6fk9947-snd-26.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yaa3lyfslim1h3v3kljl16gg8jk2qvi9-snd-26.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- snd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- snd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- snd
