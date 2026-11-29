From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-gtk: 5.1.7 -> 5.1.8
Date: Sun, 29 Nov 2026 00:21:49 +0000
Message-ID: <594569.c7248060128@nixpkgs.nixlore.dev>
In-Reply-To: <594569@nixpkgs.nixlore.dev>
References: <594569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594569#issuecomment-7248060128
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594569`
Commit: [`b0828edf1e4728dc74555915c4a1ff75ea2295c4`](https://github.com/NixOS/nixpkgs/commit/b0828edf1e4728dc74555915c4a1ff75ea2295c4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b0828edf1e4728dc74555915c4a1ff75ea2295c4..pull/594569/head))
Merge: [`45a7bd73c06cdca0cc866aad4c37c8624c34f06e`](https://github.com/NixOS/nixpkgs/commit/45a7bd73c06cdca0cc866aad4c37c8624c34f06e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46205559031/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3npy2vfvql73yzs9p3rbd6v5wncs0r9q-mlterm-3.9.4 \
  /nix/store/9najarac7a2macxfhifk89ysw336ii6z-fcitx5-with-addons-5.1.23 \
  /nix/store/kmx0fx7w8hz41a5nps6paq4iz46jkipi-fcitx5-gtk-5.1.8 \
  /nix/store/isalgaqzgaq2y1zf4fsqwrsz89c1lnid-mlterm-3.9.4 \
  /nix/store/q7k22arhs9b6w57y4j7p3i3barpvmck4-fcitx5-gtk-5.1.8-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/virjy8jlwz4vc6swn5n2ahbhxh9ymni8-fcitx5-gtk-5.1.8 \
  /nix/store/a9z3nbphap4m9cvnrl44iv19dnrzqxi7-fcitx5-gtk-5.1.8-dev \
  /nix/store/rq1jnl18vy1z6y8g1n7zagv9dvi4pv2w-mlterm-3.9.4 \
  /nix/store/jk9vmm5xffk0mccd8q40rrpwn4ihizxa-mlterm-3.9.4 \
  /nix/store/lxzfkn2mhfzm79bfc6nrk2q8ww8v1bfm-fcitx5-with-addons-5.1.23
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- fcitx5-gtk
- mlterm-wayland
- mlterm
- kdePackages.fcitx5-with-addons (qt6Packages.fcitx5-with-addons)

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- fcitx5-gtk
- mlterm-wayland
- mlterm
- qt6Packages.fcitx5-with-addons (kdePackages.fcitx5-with-addons)
