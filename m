From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todo-txt-cli: 2.13.0 -> 2.15.0
Date: Fri, 23 Oct 2026 03:01:45 +0000
Message-ID: <558956.c6356342298@nixpkgs.nixlore.dev>
In-Reply-To: <558956@nixpkgs.nixlore.dev>
References: <558956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558956#issuecomment-6356342298
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558956`
Commit: [`0f6176592c21955d01c6d63b6ac6798e69f2408e`](https://github.com/NixOS/nixpkgs/commit/0f6176592c21955d01c6d63b6ac6798e69f2408e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f6176592c21955d01c6d63b6ac6798e69f2408e..pull/558956/head))
Merge: [`d95b48274b1a361ff46023cfd87ae3a4913b23d9`](https://github.com/NixOS/nixpkgs/commit/d95b48274b1a361ff46023cfd87ae3a4913b23d9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39892481629/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/71y0lak09ip6ibfm99nkdsmcc1sh3hkh-todofi.sh-1.0.0 \
  /nix/store/pgdj0g7h56v03hpihzifq3b9s0s4cvk1-todo.txt-cli-2.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pkahn9w8n2rp3j1ngpnvg4qsnqk25yzj-todofi.sh-1.0.0 \
  /nix/store/cfchjvid1azrz6jns0f3q4if0x2sz5fh-todo.txt-cli-2.14.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/53qsrghpmis6qlgqjmgynfsynil4x5mi-todo.txt-cli-2.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- todo-txt-cli
- todofi-sh

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- todo-txt-cli
- todofi-sh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- todo-txt-cli
