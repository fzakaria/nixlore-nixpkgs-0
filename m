From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-ktop: 0.5.3 -> 0.7.2
Date: Wed, 18 Nov 2026 21:00:48 +0000
Message-ID: <589758.c6991505016@nixpkgs.nixlore.dev>
In-Reply-To: <589758@nixpkgs.nixlore.dev>
References: <589758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589758#issuecomment-6991505016
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589758`
Commit: [`f549b7ed635c5434859b4fefface4c3af36cfeaa`](https://github.com/NixOS/nixpkgs/commit/f549b7ed635c5434859b4fefface4c3af36cfeaa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f549b7ed635c5434859b4fefface4c3af36cfeaa..pull/589758/head))
Merge: [`74db5edacb85e7d2d3b698e75004098492e7b970`](https://github.com/NixOS/nixpkgs/commit/74db5edacb85e7d2d3b698e75004098492e7b970)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44395425633/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7cnd1mh3if4mb1d4smaw26ckghn8qc49-kubectl-ktop-0.7.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/18m9lk6h7x940hgcsamavr2pyky1rs6n-kubectl-ktop-0.7.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qz1ai3f1d9grcv03z8srr94ghc500mp6-kubectl-ktop-0.7.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubectl-ktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubectl-ktop

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kubectl-ktop
