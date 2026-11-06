From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprpicker: 0.4.7 -> 0.4.8
Date: Fri, 06 Nov 2026 01:47:49 +0000
Message-ID: <582769.c6674642854@nixpkgs.nixlore.dev>
In-Reply-To: <582769@nixpkgs.nixlore.dev>
References: <582769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582769#issuecomment-6674642854
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582769`
Commit: [`f1ca31b4f5930dd1a31dc8e37f51882ed84f5aa3`](https://github.com/NixOS/nixpkgs/commit/f1ca31b4f5930dd1a31dc8e37f51882ed84f5aa3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f1ca31b4f5930dd1a31dc8e37f51882ed84f5aa3..pull/582769/head))
Merge: [`7bbcd06fd102ab5628e4ea5ec9a8668dc20b4663`](https://github.com/NixOS/nixpkgs/commit/7bbcd06fd102ab5628e4ea5ec9a8668dc20b4663)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42145874030/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4hcw3wns5wxm6wmslnkp1gbv6zrlixgh-grimblast-0.1-unstable-2026-10-22 \
  /nix/store/zdrxg7id7879i1ikn6s67xhp6fb283jf-hyprshot-1.3.0 \
  /nix/store/sxfr3m41fd2kqhp5bmbl3phzs9br7gmn-hyprpicker-0.4.8 \
  /nix/store/nw6zs8g0yh61wqnw7lzi3g3n9h479f6y-hyprpicker-0.4.8-debug
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7wlk2jpyss9br742y40m27h6jcx1c1k2-grimblast-0.1-unstable-2026-10-22 \
  /nix/store/za7z3a26ykp67mrjdpiwdf6dy1acxfzi-hyprshot-1.3.0 \
  /nix/store/d02xcb821ap7hgbd92fmp4g78mvgh2ga-hyprpicker-0.4.8 \
  /nix/store/1cmxfh1c1d3c25lasj3lp04sfafss0wc-hyprpicker-0.4.8-debug
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- hyprpicker
- hyprshot
- grimblast

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- hyprpicker
- hyprshot
- grimblast
