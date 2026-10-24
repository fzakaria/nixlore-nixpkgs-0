From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-dash: 4.26.1 -> 4.26.2
Date: Sat, 24 Oct 2026 22:42:54 +0000
Message-ID: <578417.c6390466451@nixpkgs.nixlore.dev>
In-Reply-To: <578417@nixpkgs.nixlore.dev>
References: <578417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578417#issuecomment-6390466451
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578417`
Commit: [`10ec972db8c176e31c3260aec4587c66ff6a4b73`](https://github.com/NixOS/nixpkgs/commit/10ec972db8c176e31c3260aec4587c66ff6a4b73) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/10ec972db8c176e31c3260aec4587c66ff6a4b73..pull/578417/head))
Merge: [`e05a4b241adbcbd1efde4bf6a25ec82a9eec1acc`](https://github.com/NixOS/nixpkgs/commit/e05a4b241adbcbd1efde4bf6a25ec82a9eec1acc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40138925959/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b2l6784wbm1jxyya75hh0rpvhvzg9ra3-gh-dash-4.26.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/387idwnk6579p7hz73ylysgiy2h25kc0-gh-dash-4.26.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i54x9b1421g18s1ngynn9bg26j1ykfh7-gh-dash-4.26.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gh-dash

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gh-dash

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gh-dash
