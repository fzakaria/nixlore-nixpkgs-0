From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feedbackd: 0.8.9 -> 0.8.10
Date: Sat, 24 Oct 2026 23:03:09 +0000
Message-ID: <578377.c6390651442@nixpkgs.nixlore.dev>
In-Reply-To: <578377@nixpkgs.nixlore.dev>
References: <578377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578377#issuecomment-6390651442
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578377`
Commit: [`a07423af45bfcd9d8eefb56c9b3f8877e20586d2`](https://github.com/NixOS/nixpkgs/commit/a07423af45bfcd9d8eefb56c9b3f8877e20586d2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a07423af45bfcd9d8eefb56c9b3f8877e20586d2..pull/578377/head))
Merge: [`52761719007291c5defa19f7abe5a61ef4266ad8`](https://github.com/NixOS/nixpkgs/commit/52761719007291c5defa19f7abe5a61ef4266ad8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40139903723/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7yggnmjfhrnqqakh32v75imgr8j9lp0m-feedbackd-device-themes-0.8.8 \
  /nix/store/awziryfjpqxbxp9lpsg0pc3y2znj8gwh-megapixels-2.1.0 \
  /nix/store/7mqjj69p4grs4aqcrqjssby3bxn3y1mf-highscore-unwrapped-0-unstable-2026-02-01 \
  /nix/store/h05yffj6s6g53p3l2i4i4qns3262krvl-feedbackd-0.8.10-dev \
  /nix/store/ai62y5iy76c8y0r652dqnimh2ljhz2ml-highscore-0-unstable-2026-02-01 \
  /nix/store/l0hhkdggyll86iwd86ikyilashfnafib-phosh-0.54.0 \
  /nix/store/lwbck3x7lrrnid0wy7a56rxcpl1y039l-phosh-mobile-settings-0.54.0 \
  /nix/store/b0s7kgsv1kg3kqwmfzwk18500003zmi3-stevia-0.54.0 \
  /nix/store/sfv9h7a6h6y351h6m7j17hnifcyq03vv-feedbackd-0.8.10-devdoc \
  /nix/store/vlggjfapzhxf0qlhvlpkk7rk30jwyfqg-feedbackd-0.8.10 \
  /nix/store/s0x4ixiziqsffp7q1myjmv4zx61bapx1-chatty-0.8.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zyg1c70h71zbvylz0yk7fcgl9m26yygn-phosh-0.54.0 \
  /nix/store/0pm2gqrizc860ni49mvn5z1py96kjhgj-feedbackd-0.8.10-devdoc \
  /nix/store/35addpk28c8c3n2wq4x7ivz0k9yd3xdi-feedbackd-0.8.10 \
  /nix/store/bqm3acijll1c91z71rqfswxwr8ph760v-feedbackd-0.8.10-dev \
  /nix/store/xcjlngn3g78y1lnnrcdp6xdahj182j6c-chatty-0.8.9 \
  /nix/store/c8fbnfynk25z6zg8rzifmqbf4qd50nm4-megapixels-2.1.0 \
  /nix/store/dsgw25fv0jhlxr5mx3nfjvij322w3jh5-highscore-unwrapped-0-unstable-2026-02-01 \
  /nix/store/18ihjdkwi0ayb87lvdl7v39s0y6kc0yr-feedbackd-device-themes-0.8.8 \
  /nix/store/rk4vfxyg75474a23a505jzh6r63x191b-stevia-0.54.0 \
  /nix/store/23wwplxcf0z2rffxv48snab7ild9h69g-phosh-mobile-settings-0.54.0 \
  /nix/store/lrzazg85hmas4kbf6pjac4vjazkm6z9h-highscore-0-unstable-2026-02-01
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- calls
- squeekboard

  :white_check_mark: 9 packages built:

- feedbackd
- feedbackd-device-themes
- highscore
- highscore-unwrapped
- megapixels
- chatty
- stevia
- phosh
- phosh-mobile-settings

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- calls
- squeekboard

  :white_check_mark: 9 packages built:

- feedbackd
- feedbackd-device-themes
- highscore
- highscore-unwrapped
- megapixels
- chatty
- stevia
- phosh
- phosh-mobile-settings
