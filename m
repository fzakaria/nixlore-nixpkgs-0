From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noson: 5.6.25 -> 5.7.8
Date: Sun, 25 Oct 2026 13:31:32 +0000
Message-ID: <528154.c6398273626@nixpkgs.nixlore.dev>
In-Reply-To: <528154@nixpkgs.nixlore.dev>
References: <528154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528154#issuecomment-6398273626
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 528154`
Commit: [`10bb49ec194339f012287446935dda59b60419fa`](https://github.com/NixOS/nixpkgs/commit/10bb49ec194339f012287446935dda59b60419fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/10bb49ec194339f012287446935dda59b60419fa..pull/528154/head))
Merge: [`df1a2ed54bc927a99880de3c5798aa79020dc798`](https://github.com/NixOS/nixpkgs/commit/df1a2ed54bc927a99880de3c5798aa79020dc798)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40197676682/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/799xrrj1mwjgjy0ic77l5kpq4p5r59jh-noson-5.7.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fm8hw03fc6c44g7zisy3k65wzq1wna39-noson-5.7.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- noson

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- noson

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- noson
