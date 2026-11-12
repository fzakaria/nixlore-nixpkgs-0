From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse-backup: 2.8.0 -> 2.8.3
Date: Thu, 12 Nov 2026 18:13:35 +0000
Message-ID: <586973.c6831997711@nixpkgs.nixlore.dev>
In-Reply-To: <586973@nixpkgs.nixlore.dev>
References: <586973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586973#issuecomment-6831997711
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586973`
Commit: [`e142289910e054b66be23d91589f9be4b75f5cb5`](https://github.com/NixOS/nixpkgs/commit/e142289910e054b66be23d91589f9be4b75f5cb5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e142289910e054b66be23d91589f9be4b75f5cb5..pull/586973/head))
Merge: [`ae382bf1d0f1420f591358de07804a16bb65ac28`](https://github.com/NixOS/nixpkgs/commit/ae382bf1d0f1420f591358de07804a16bb65ac28)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43270315658/attempts/1

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/na9jiisz3g4345rq576zbqs4v76fqi3k-clickhouse-backup-2.8.3
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- clickhouse-backup

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clickhouse-backup

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- clickhouse-backup
