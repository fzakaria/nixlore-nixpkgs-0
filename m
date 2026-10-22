From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jacktrip: 3.0.0 -> 3.0.1
Date: Thu, 22 Oct 2026 21:43:56 +0000
Message-ID: <561721.c6351981647@nixpkgs.nixlore.dev>
In-Reply-To: <561721@nixpkgs.nixlore.dev>
References: <561721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561721#issuecomment-6351981647
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561721`
Commit: [`e52d81a3e90f45e7ff5bee6b7d4cc0cce55a700e`](https://github.com/NixOS/nixpkgs/commit/e52d81a3e90f45e7ff5bee6b7d4cc0cce55a700e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e52d81a3e90f45e7ff5bee6b7d4cc0cce55a700e..pull/561721/head))
Merge: [`ffdc5e27b068a59be0e167a47c97ba3726e15fad`](https://github.com/NixOS/nixpkgs/commit/ffdc5e27b068a59be0e167a47c97ba3726e15fad)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39853285275/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l25n451jjacc6jyzhh2nan1mc0ljpfi9-jacktrip-3.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/09681gd46ily9b17crv3yp1hldq6mf4l-jacktrip-3.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jacktrip

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jacktrip

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
