From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-email: 5.9.1 -> 5.9.4
Date: Sat, 31 Oct 2026 09:47:07 +0000
Message-ID: <500081.c6541862866@nixpkgs.nixlore.dev>
In-Reply-To: <500081@nixpkgs.nixlore.dev>
References: <500081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500081#issuecomment-6541862866
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 500081`
Commit: [`8077994f608b2b3a5d984cbcac8f180eae668962`](https://github.com/NixOS/nixpkgs/commit/8077994f608b2b3a5d984cbcac8f180eae668962) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8077994f608b2b3a5d984cbcac8f180eae668962..pull/500081/head))
Merge: [`b9615b7ecdf1bb7abfdf1f70064ee263bf46366b`](https://github.com/NixOS/nixpkgs/commit/b9615b7ecdf1bb7abfdf1f70064ee263bf46366b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41188033746/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l365hkp7hkhls2a6hhn25z9zgjvcqmcy-git-protonmail-5.9.4 \
  /nix/store/qjpcxckdzsf3ydxidsrgqk3382imjw77-git-msgraph-5.9.4 \
  /nix/store/bwic80hlbmzjv01hym4slbsl8liw1zbm-git-credential-gmail-5.9.4 \
  /nix/store/9210fadbzszrl4mhjz93ssxyy91jj1jk-git-credential-email-5.9.4 \
  /nix/store/yxy7dg37k1dgi0s98bwrjwnsy150qy1r-git-credential-aol-5.9.4 \
  /nix/store/1iiimkljnm9vqkjvw45fvw18lgxvfbw1-git-credential-yahoo-5.9.4 \
  /nix/store/hq47xhlzp8f6cn1k79y5q5qyf3fc53m5-git-credential-outlook-5.9.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/asgakbpkdg08sd6713bvb6ngqhmcqb83-git-credential-email-5.9.4 \
  /nix/store/qgrv7ndq7n1qgbz31jxdjb918piiww92-git-credential-gmail-5.9.4 \
  /nix/store/zzc0gyry9zfv8wflj7a9bhylgi4r5cfw-git-credential-yahoo-5.9.4 \
  /nix/store/yd1c5ix4aqdzyhf5i8r5a307cixgv2k4-git-credential-aol-5.9.4 \
  /nix/store/s6sj0hd8rdghimvm3pd334lsiikz7f0w-git-protonmail-5.9.4 \
  /nix/store/r37z4k8yr09hk3158kgv0q0nzx8b9sja-git-msgraph-5.9.4 \
  /nix/store/q5wynp2sgyznsnpvw2w8vr442f0nw48l-git-credential-outlook-5.9.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q61f470vypsy62g634632wsji9b1lpkx-git-credential-outlook-5.9.4 \
  /nix/store/05cv1l4jq0pyxscdb6dqm4avhnw6j87m-git-msgraph-5.9.4 \
  /nix/store/cvydh1lcri1kxnllsbsnqx82zqiq1nz5-git-credential-yahoo-5.9.4 \
  /nix/store/2vqs0znfipd36lw4mz10w1pkggl1qgmd-git-credential-aol-5.9.4 \
  /nix/store/i9s2gkvb8ibim3ax6ybp22ap6j4p4niz-git-credential-gmail-5.9.4
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- git-credential-aol
- git-credential-outlook
- git-credential-yahoo
- git-msgraph
- git-credential-gmail
- git-protonmail
- git-credential-email

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- git-credential-gmail
- git-credential-outlook
- git-credential-yahoo
- git-msgraph
- git-credential-aol
- git-protonmail
- git-credential-email

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- git-credential-email
- git-protonmail

  :white_check_mark: 5 packages built:

- git-credential-aol
- git-credential-gmail
- git-credential-outlook
- git-credential-yahoo
- git-msgraph
