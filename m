From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sydbox: 3.51.2 -> 3.59.0
Date: Sun, 25 Oct 2026 05:57:24 +0000
Message-ID: <517427.c6394146931@nixpkgs.nixlore.dev>
In-Reply-To: <517427@nixpkgs.nixlore.dev>
References: <517427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517427#issuecomment-6394146931
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 517427`
Commit: [`777092fa93bdd30fcbd062f9a1a6463a0172c3bb`](https://github.com/NixOS/nixpkgs/commit/777092fa93bdd30fcbd062f9a1a6463a0172c3bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/777092fa93bdd30fcbd062f9a1a6463a0172c3bb..pull/517427/head))
Merge: [`5d052224f8445c9803aa88a9b3c34fe5d531e722`](https://github.com/NixOS/nixpkgs/commit/5d052224f8445c9803aa88a9b3c34fe5d531e722)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40166356270/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p6k6jvl1wcm2b3cvvfaynscw2838qv4r-sydbox-3.59.0-man \
  /nix/store/3qxyn4zv0450aajxxk76j47fkkycvbxx-sydbox-3.59.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d1gk5dzj0a7gj8w3h9am74rawynsqflr-sydbox-3.59.0 \
  /nix/store/jsaqk3lx939i632rhkm3vwybh353ilyr-sydbox-3.59.0-man
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sydbox

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sydbox
