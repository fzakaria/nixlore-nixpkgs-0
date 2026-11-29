From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nedit: 5.8 -> 5.8.1
Date: Sun, 29 Nov 2026 01:22:42 +0000
Message-ID: <594564.c7248742521@nixpkgs.nixlore.dev>
In-Reply-To: <594564@nixpkgs.nixlore.dev>
References: <594564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594564#issuecomment-7248742521
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594564`
Commit: [`abbd0eadc67a0f6ad45232c7e46054010088b9eb`](https://github.com/NixOS/nixpkgs/commit/abbd0eadc67a0f6ad45232c7e46054010088b9eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/abbd0eadc67a0f6ad45232c7e46054010088b9eb..pull/594564/head))
Merge: [`462344c36a8756736a86d69111ca822011b7ef52`](https://github.com/NixOS/nixpkgs/commit/462344c36a8756736a86d69111ca822011b7ef52)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46209888774/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1xlfg8jk6yxa2xqhim3vqdvi3dbwv2yb-nedit-5.8.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4aaf8ims32qabhpr9f00061hsc66q815-nedit-5.8.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nedit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nedit

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- nedit
