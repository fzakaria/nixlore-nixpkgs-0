From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mayim: 1.3.2 -> 1.4.2
Date: Wed, 21 Oct 2026 09:40:30 +0000
Message-ID: <570019.c6312875376@nixpkgs.nixlore.dev>
In-Reply-To: <570019@nixpkgs.nixlore.dev>
References: <570019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570019#issuecomment-6312875376
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570019`
Commit: [`e23a4634429acde8400187d402ab03e355da8304`](https://github.com/NixOS/nixpkgs/commit/e23a4634429acde8400187d402ab03e355da8304) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e23a4634429acde8400187d402ab03e355da8304..pull/570019/head))
Merge: [`4463bdd64eaecf1a5e3ae4295818780720c60446`](https://github.com/NixOS/nixpkgs/commit/4463bdd64eaecf1a5e3ae4295818780720c60446)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39578194955/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8xr2fspi13p724q2l98pmhsvh9iq960a-python3.14-mayim-1.4.2-dist \
  /nix/store/x2zwzrkcbvxg8n1j9w3v46v8xhhbd8vn-python3.14-mayim-1.4.2 \
  /nix/store/qm6vmcw83dy343qc5a2alpp8g14rkcvn-python3.13-mayim-1.4.2-dist \
  /nix/store/318hvam57szwrp0igb9w53bhv2w42i53-python3.13-mayim-1.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h5sjvak2qhvqd2xqzam86b1m7jc5q6x8-python3.14-mayim-1.4.2-dist \
  /nix/store/rdsv0gx4jxbcvws7vq3fgb7rj0w2yvnw-python3.14-mayim-1.4.2 \
  /nix/store/24p1qka2ndp54sc9jlgxkfg2k7l2zspq-python3.13-mayim-1.4.2 \
  /nix/store/vhi2hl5jnfx0sggd8cryf5h8qsn6yr3l-python3.13-mayim-1.4.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m7ir26brissbz2jqf6wywggswkwgb002-python3.13-mayim-1.4.2-dist \
  /nix/store/az0k4f7l1ngqiinnl315gq9d744gh2dl-python3.13-mayim-1.4.2 \
  /nix/store/kzmjcqcczr2qdh8j5p7djpj1kh6cllsq-python3.14-mayim-1.4.2-dist \
  /nix/store/2hckxn4cs64b3nc9smph4rg3zdpfd634-python3.14-mayim-1.4.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.mayim
- python314Packages.mayim

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.mayim
- python313Packages.mayim

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.mayim
- python314Packages.mayim
