From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ida-settings: 3.5.1 -> 3.5.2
Date: Thu, 22 Oct 2026 01:12:30 +0000
Message-ID: <566999.c6330246187@nixpkgs.nixlore.dev>
In-Reply-To: <566999@nixpkgs.nixlore.dev>
References: <566999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566999#issuecomment-6330246187
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566999`
Commit: [`54ef68c1622b942b95175036c31f721998258d18`](https://github.com/NixOS/nixpkgs/commit/54ef68c1622b942b95175036c31f721998258d18) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54ef68c1622b942b95175036c31f721998258d18..pull/566999/head))
Merge: [`91f54f1aba7c9d16fa80486cdbf24f6a5b65e74d`](https://github.com/NixOS/nixpkgs/commit/91f54f1aba7c9d16fa80486cdbf24f6a5b65e74d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39701071790/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nm7b0lcd5c9s67b42v33dciqpmwyw1nm-python3.14-flare-capa-10.0.0-dist \
  /nix/store/1biqsb0pvgb4gx9wrhajirqb0g58s83b-python3.14-flare-capa-10.0.0 \
  /nix/store/vrdwmakjc1nx76qmcv7r3hb9w2i7f89r-python3.14-ida-settings-3.5.2 \
  /nix/store/5yscy7q3sci9an1jmhvjn7nd85f4nljq-python3.13-ida-settings-3.5.2 \
  /nix/store/lzkjkqc48agvygjnwx6sprnw7iihnahc-python3.14-ida-settings-3.5.2-dist \
  /nix/store/v7xbv2xpicn3rpqaqll753qgjdb8nsc0-python3.13-ida-settings-3.5.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9iww9ja98y0fjq22kxm9kk6wrm2dkp8j-python3.13-ida-settings-3.5.2-dist \
  /nix/store/d15l842cz06igjrhq1n0h7vg3fja8dp6-python3.14-flare-capa-10.0.0-dist \
  /nix/store/2fkqhzq2rqd38z15rgazvvil0wzgq95h-python3.14-flare-capa-10.0.0 \
  /nix/store/g0d7vwafj69k4sjxg59b3r7d1q62ap1y-python3.13-ida-settings-3.5.2 \
  /nix/store/94l2d944a7mwrwbzs0wf9f1hdi8l63p0-python3.14-ida-settings-3.5.2 \
  /nix/store/r3d9gxwhcar4x5z6sfxh7x9wbn4nymsj-python3.14-ida-settings-3.5.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5apdsxqg8nykm0mw7fz9xxvsqaj7x0bz-python3.14-ida-settings-3.5.2-dist \
  /nix/store/95k6zpllmy2nv3v9pkqx0hg7392406p2-python3.13-ida-settings-3.5.2 \
  /nix/store/vb7s39kacccnz6iv1asv90wcgbrg174j-python3.13-ida-settings-3.5.2-dist \
  /nix/store/lrgqw5qlvglyvxqiygn4kfci2nnahkm8-python3.14-ida-settings-3.5.2
```
---
### `x86_64-linux`

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- python313Packages.capa
- python314Packages.capa

  :white_check_mark: 3 packages built:

- python314Packages.ida-settings
- python313Packages.ida-settings
- capa

---
### `aarch64-linux`

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- python313Packages.capa
- python314Packages.capa

  :white_check_mark: 3 packages built:

- python314Packages.ida-settings
- python313Packages.ida-settings
- capa

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- capa

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- python313Packages.capa
- python314Packages.capa

  :white_check_mark: 2 packages built:

- python313Packages.ida-settings
- python314Packages.ida-settings
