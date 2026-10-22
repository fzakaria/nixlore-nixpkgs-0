From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weaviate: 1.39.2 -> 1.40.7
Date: Thu, 22 Oct 2026 18:34:52 +0000
Message-ID: <563435.c6348336548@nixpkgs.nixlore.dev>
In-Reply-To: <563435@nixpkgs.nixlore.dev>
References: <563435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563435#issuecomment-6348336548
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563435`
Commit: [`1324bc682feb614ccdc7bd446a6e7e64c1e503c3`](https://github.com/NixOS/nixpkgs/commit/1324bc682feb614ccdc7bd446a6e7e64c1e503c3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1324bc682feb614ccdc7bd446a6e7e64c1e503c3..pull/563435/head))
Merge: [`af9549441bd73bc409cf52a9ebc5054f17309690`](https://github.com/NixOS/nixpkgs/commit/af9549441bd73bc409cf52a9ebc5054f17309690)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39817528256/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h1z521qmvzdzkav7h00c8s96w93jd1w0-weaviate-1.40.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qdp7v0mdh691vb0z7bhfr5kbkgagmir5-weaviate-1.40.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c4m8447rb20hr71lb0pwqnmdjdnm558n-weaviate-1.40.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- weaviate

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- weaviate

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- weaviate
