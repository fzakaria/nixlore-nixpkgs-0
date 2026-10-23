From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitter: 0-unstable-2026-07-11 -> 0-unstable-2026-10-10
Date: Fri, 23 Oct 2026 09:30:05 +0000
Message-ID: <554340.c6361838575@nixpkgs.nixlore.dev>
In-Reply-To: <554340@nixpkgs.nixlore.dev>
References: <554340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554340#issuecomment-6361838575
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554340`
Commit: [`ad6e9c655fb5a466a1e958f57f8aca583e38128f`](https://github.com/NixOS/nixpkgs/commit/ad6e9c655fb5a466a1e958f57f8aca583e38128f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ad6e9c655fb5a466a1e958f57f8aca583e38128f..pull/554340/head))
Merge: [`ff7b745efe179e71246108f1a01b389123988ce4`](https://github.com/NixOS/nixpkgs/commit/ff7b745efe179e71246108f1a01b389123988ce4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39931177678/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xifphil4zs3wnsnlcaxh3is9wwnm5l7n-nitter-0-unstable-2026-10-10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qjvg0ci11n3scfsww6h6fykbjcf83i36-nitter-0-unstable-2026-10-10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rp6n769jcqrsnljnha9vnysg4fd4c6if-nitter-0-unstable-2026-10-10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nitter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nitter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nitter
