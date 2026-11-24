From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndi: 6.3.2.0 -> 6.4.0.2
Date: Tue, 24 Nov 2026 04:37:10 +0000
Message-ID: <592313.c7122184840@nixpkgs.nixlore.dev>
In-Reply-To: <592313@nixpkgs.nixlore.dev>
References: <592313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592313#issuecomment-7122184840
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592313`
Commit: [`aeb2d23b1d8485bf64e0116d5d8605d1ba84706b`](https://github.com/NixOS/nixpkgs/commit/aeb2d23b1d8485bf64e0116d5d8605d1ba84706b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aeb2d23b1d8485bf64e0116d5d8605d1ba84706b..pull/592313/head))
Merge: [`d7985d3ad42c849ab8d9e786f2e234364c7eab45`](https://github.com/NixOS/nixpkgs/commit/d7985d3ad42c849ab8d9e786f2e234364c7eab45)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45325994202/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3yi6p9ffxlwzw02fr8nmlkab7789wblq-distroav-6.1.1 \
  /nix/store/k0fdhfaz6fhgx7vhw1m1519xflw0d58y-v4l2-to-ndi-0-unstable-2022-09-14 \
  /nix/store/iihphyczj1rxjmim5m2jr190py1ds8qf-ndi-6-6.4.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j78awr9pcm9a6vlrad9gv1sg2wvh33x9-distroav-6.1.1 \
  /nix/store/23h5h09hq9937xrfjv5yph6whchz80gg-ndi-6-6.4.0.2 \
  /nix/store/sqnd38b22h8j7cl1k818x7mbfq4dhhml-v4l2-to-ndi-0-unstable-2022-09-14
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ndi
- v4l2-to-ndi
- obs-studio-plugins.distroav

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- ndi
- v4l2-to-ndi
- obs-studio-plugins.distroav
