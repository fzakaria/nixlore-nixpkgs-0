From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infracost: 0.10.50 -> 0.10.54
Date: Mon, 30 Nov 2026 09:38:24 +0000
Message-ID: <595384.c7274483849@nixpkgs.nixlore.dev>
In-Reply-To: <595384@nixpkgs.nixlore.dev>
References: <595384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595384#issuecomment-7274483849
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130093824.uLi1mlEHf785ta8KvrbItC22tgx7sHPLGHNDj3bW72A@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595384`
Commit: [`50a52b11424f33f0bc735f3a337339c36aa3b5ab`](https://github.com/NixOS/nixpkgs/commit/50a52b11424f33f0bc735f3a337339c36aa3b5ab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/50a52b11424f33f0bc735f3a337339c36aa3b5ab..pull/595384/head))
Merge: [`682b01c4bb5d785fbf8d7daebe22c02b108e569d`](https://github.com/NixOS/nixpkgs/commit/682b01c4bb5d785fbf8d7daebe22c02b108e569d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46389663203/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q10wbhjvbn39cn1fnfcbdgyd7m77im3p-infracost-0.10.51
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m7fxrn6zfallba917dzyskra9rqd5yy1-infracost-0.10.51
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- infracost

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- infracost

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- infracost
