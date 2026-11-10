From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bc-detect-secrets: disable two diff-scanning tests everywhere
Date: Tue, 10 Nov 2026 13:55:57 +0000
Message-ID: <582549.c6769186735@nixpkgs.nixlore.dev>
In-Reply-To: <582549@nixpkgs.nixlore.dev>
References: <582549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582549#issuecomment-6769186735
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 582549`
Commit: [`e5b8371bdd63fea52d641ad10550dfaad88c8db7`](https://github.com/NixOS/nixpkgs/commit/e5b8371bdd63fea52d641ad10550dfaad88c8db7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e5b8371bdd63fea52d641ad10550dfaad88c8db7..pull/582549/head))
Merge: [`5dd3977bf29fbe5b920d471b4e3506a1371c65c6`](https://github.com/NixOS/nixpkgs/commit/5dd3977bf29fbe5b920d471b4e3506a1371c65c6)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/42827166344/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/ywm8bbibz1h6qs5l75wi9adgyvpx33vm-python3.13-bc-detect-secrets-1.5.52-dist \
  /nix/store/145ld3df77yy4mmayszxsajcxlwixb45-python3.13-bc-detect-secrets-1.5.52 \
  /nix/store/scfyppql5k5rz5rni3yxkqfpq8zdzf3w-checkov-3.3.26 \
  /nix/store/ksm50ngw56jgq45cx0cmng2rwzfrx0rv-python3.14-bc-detect-secrets-1.5.52 \
  /nix/store/lbbnh8yjg80rjdw4wa4lzymcgf87g9ck-python3.14-bc-detect-secrets-1.5.52-dist \
  /nix/store/6n15s2y13v5rralxkjrciqq454h47ghn-checkov-3.3.26-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/adcqqwpigxjiah8bil6rlnvdm643ndbj-python3.13-bc-detect-secrets-1.5.52 \
  /nix/store/87drwfb7d0iga29qp3qplpbid3kc5g4r-checkov-3.3.26-dist \
  /nix/store/2pp5xc7kdhspijb5fxs1vnr6v23kcs8c-python3.13-bc-detect-secrets-1.5.52-dist \
  /nix/store/3nsdpd5q9ksd5qjjwfk93rpga8vxcvim-python3.14-bc-detect-secrets-1.5.52-dist \
  /nix/store/z12azs475y510g3qnhh2i49g6iwgrqaa-checkov-3.3.26 \
  /nix/store/lmvrwl5xns9cd7ikmw7dygrinjs6r055-python3.14-bc-detect-secrets-1.5.52
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- python313Packages.bc-detect-secrets
- python314Packages.bc-detect-secrets
- checkov

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- python314Packages.bc-detect-secrets
- python313Packages.bc-detect-secrets
- checkov

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
