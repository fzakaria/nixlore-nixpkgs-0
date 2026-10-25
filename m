From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysma: 1.1.9 -> 1.1.10
Date: Sun, 25 Oct 2026 05:34:24 +0000
Message-ID: <520070.c6393966265@nixpkgs.nixlore.dev>
In-Reply-To: <520070@nixpkgs.nixlore.dev>
References: <520070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520070#issuecomment-6393966265
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 520070`
Commit: [`17b6f26ff7519d65812c825e2d075079ac8b2627`](https://github.com/NixOS/nixpkgs/commit/17b6f26ff7519d65812c825e2d075079ac8b2627) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/17b6f26ff7519d65812c825e2d075079ac8b2627..pull/520070/head))
Merge: [`777639e4548a82df2fd10b23615a0d13025ca176`](https://github.com/NixOS/nixpkgs/commit/777639e4548a82df2fd10b23615a0d13025ca176)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40165848700/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4fw6aj739x97rap7503z0c8dsbcjl14r-python3.14-pysma-1.1.10 \
  /nix/store/sm00qvhk73xgv47yik4bl9g5aji0hx5b-python3.14-pysma-1.1.10-dist \
  /nix/store/4bk2snrbqwhcljkxrff72bbrdbzj8mi4-python3.13-pysma-1.1.10 \
  /nix/store/76g76zg9g0l55wnpmf374di11c8mirmw-python3.13-pysma-1.1.10-dist \
  /nix/store/3msryj8dlxhk20vzh9hgfivj6yhajk0d-homeassistant-test-sma-2026.10.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2l67jkfav71bmd16yry8295z7z6qxi3n-python3.14-pysma-1.1.10-dist \
  /nix/store/y94h6v5hd79sh50qnakvhnjqkbajhza9-homeassistant-test-sma-2026.10.3 \
  /nix/store/4fcj1k4lg44n5bhc777096v5jh8hgqx8-python3.13-pysma-1.1.10-dist \
  /nix/store/h5y0gh20wfnya09kvhbhs39rcrwfwwik-python3.13-pysma-1.1.10 \
  /nix/store/j0v53px8a5vn9avn4sqfmb872268dsjx-python3.14-pysma-1.1.10
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.pysma
- python313Packages.pysma
- tests.home-assistant-components.sma

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.pysma
- python314Packages.pysma
- tests.home-assistant-components.sma
