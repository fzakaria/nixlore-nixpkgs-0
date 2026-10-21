From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyx: 2.5.1 -> 2.5.3
Date: Wed, 21 Oct 2026 23:19:03 +0000
Message-ID: <567595.c6328728313@nixpkgs.nixlore.dev>
In-Reply-To: <567595@nixpkgs.nixlore.dev>
References: <567595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567595#issuecomment-6328728313
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567595`
Commit: [`2217619e6fbe101d713ab391fd4b87b79f5de721`](https://github.com/NixOS/nixpkgs/commit/2217619e6fbe101d713ab391fd4b87b79f5de721) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2217619e6fbe101d713ab391fd4b87b79f5de721..pull/567595/head))
Merge: [`a9f92e529d442cbb20317f88883609a67974fd9e`](https://github.com/NixOS/nixpkgs/commit/a9f92e529d442cbb20317f88883609a67974fd9e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39690078665/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/14hd581b188cfvjhxdnwczlz5bkahbsm-recoll-krunner-1.43.9 \
  /nix/store/kp84lxljr70k2z9azz74cxbpq0w1n7wm-recoll-kio-1.43.9 \
  /nix/store/bd810awhvxlpygv4l84j9qb7yc7hicyr-recoll-1.43.9 \
  /nix/store/kx45hx3fdimjami7qh55z8jhnd9vqaa3-lyx-2.5.3 \
  /nix/store/yajp1hk3v6zrslkdz6hxj5y049av0kx3-recoll-1.43.9 \
  /nix/store/ianfslhsnfzjg2pmz9hjhl0pd00l32h2-recoll-1.43.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/73wg3f28wcfb366vjk5w37f99swykgfb-recoll-kio-1.43.9 \
  /nix/store/6ds9986ns6nv1wsmv0yg32ya9s1mccm2-recoll-1.43.9 \
  /nix/store/bys7g2ab0nw8pxg9sr2abw9q5njcqy9h-recoll-1.43.9 \
  /nix/store/hcqihf33ssybnvz7xzdvcyw0war1a0wj-lyx-2.5.3 \
  /nix/store/w9p2f0vz72q3hrfh3q4iwsci9p7p1kh0-recoll-1.43.9 \
  /nix/store/8y7b0x83l79ph0ic5vz0pjiiybq6yxqz-recoll-krunner-1.43.9
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- lyx
- recoll (python314Packages.recoll)
- python313Packages.recoll
- recoll-nox
- recoll-kio
- recoll-krunner

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- lyx
- recoll (python314Packages.recoll)
- python313Packages.recoll
- recoll-nox
- recoll-kio
- recoll-krunner

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
