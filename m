From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.servestatic: 4.3.4 -> 4.5.1
Date: Tue, 20 Oct 2026 15:36:08 +0000
Message-ID: <572849.c6294703817@nixpkgs.nixlore.dev>
In-Reply-To: <572849@nixpkgs.nixlore.dev>
References: <572849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572849#issuecomment-6294703817
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572849`
Commit: [`0d0f75ffe44292c7af528b3f111effd5ca12c181`](https://github.com/NixOS/nixpkgs/commit/0d0f75ffe44292c7af528b3f111effd5ca12c181) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d0f75ffe44292c7af528b3f111effd5ca12c181..pull/572849/head))
Merge: [`a381620a8357fbb6843765c8fa391043f35a0966`](https://github.com/NixOS/nixpkgs/commit/a381620a8357fbb6843765c8fa391043f35a0966)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39447561651/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8lfql0vz8wmrxnph1q2xy535bqb38c6y-python3.14-servestatic-4.4.0-dist \
  /nix/store/f4h3g809m4gb6phazcywnxv8mhq004a1-python3.14-servestatic-4.4.0 \
  /nix/store/5cpj3076524znp6q01v7yq4pcgnyy69c-lasuite-docs-5.7.0-dist \
  /nix/store/rdf2jd6hnwd5jw330n2ci07q8c1lbbly-python3.13-servestatic-4.4.0 \
  /nix/store/mccklb5kh8fpal1w882qsmxjpyaj081n-python3.13-servestatic-4.4.0-dist \
  /nix/store/53v0p6vxs2d2wcmvzffzxvdk9gvkg45m-lasuite-docs-5.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zzd3c54j66f5549vgiqd763hcglqwrk5-python3.14-servestatic-4.4.0-dist \
  /nix/store/7h7lfs1sfa2gy2nchq3bafxm61rb289b-lasuite-docs-5.7.0 \
  /nix/store/v14mhs6ilgqyr1ha9r4m6vrbpycnvrrj-lasuite-docs-5.7.0-dist \
  /nix/store/3vkk7qfin5rl3ra0mr8l9v86v9lr3lv0-python3.13-servestatic-4.4.0-dist \
  /nix/store/0krhgv8gfnzvlfv17c4x4rfz6467wvsb-python3.13-servestatic-4.4.0 \
  /nix/store/qyfl3v29a5xjwag4md44ya6hnqcz4p40-python3.14-servestatic-4.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q9nvn0iigin0b6l94nagzzxid2cwqmpk-python3.13-servestatic-4.4.0 \
  /nix/store/2dn2kjasgfinqparbn43smxa88wwlhr4-python3.14-servestatic-4.4.0 \
  /nix/store/4li4m9jfyyzxd1dr51i5jiqx5fwlw836-python3.13-servestatic-4.4.0-dist \
  /nix/store/xpryx258zgl9nzn14j8if1bsqrwpr4im-python3.14-servestatic-4.4.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.servestatic
- python313Packages.servestatic
- lasuite-docs

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.servestatic
- python314Packages.servestatic
- lasuite-docs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.servestatic
- python314Packages.servestatic
