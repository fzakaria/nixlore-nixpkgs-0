From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auth0-cli: 1.32.0 -> 1.33.0
Date: Fri, 23 Oct 2026 09:12:31 +0000
Message-ID: <554394.c6361537029@nixpkgs.nixlore.dev>
In-Reply-To: <554394@nixpkgs.nixlore.dev>
References: <554394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554394#issuecomment-6361537029
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554394`
Commit: [`6c579ab893d059167e4374017ffc193df38c43a6`](https://github.com/NixOS/nixpkgs/commit/6c579ab893d059167e4374017ffc193df38c43a6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c579ab893d059167e4374017ffc193df38c43a6..pull/554394/head))
Merge: [`98815bf6498e4152f331ffe4e759aad9e168238c`](https://github.com/NixOS/nixpkgs/commit/98815bf6498e4152f331ffe4e759aad9e168238c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39929322558/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/flbj8kk9gwz2kay2m0z3p1xbpp6hyhgs-auth0-cli-1.33.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m42dcsb0apnnmwyikwdbpf7zdq8i6gfs-auth0-cli-1.33.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qmjp3ypzhjqnqaa5b7cmzjr5l02lcg04-auth0-cli-1.33.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- auth0-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- auth0-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- auth0-cli
