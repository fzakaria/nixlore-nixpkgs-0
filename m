From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.weheat: 2026.4.8 -> 2026.9.3
Date: Fri, 23 Oct 2026 02:42:59 +0000
Message-ID: <559186.c6356113390@nixpkgs.nixlore.dev>
In-Reply-To: <559186@nixpkgs.nixlore.dev>
References: <559186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559186#issuecomment-6356113390
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559186`
Commit: [`98bb3a75c155e3901a7bec6256ee4f15549c3f00`](https://github.com/NixOS/nixpkgs/commit/98bb3a75c155e3901a7bec6256ee4f15549c3f00) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98bb3a75c155e3901a7bec6256ee4f15549c3f00..pull/559186/head))
Merge: [`6526324a4763a9e5834a7c6389dd469e046b174c`](https://github.com/NixOS/nixpkgs/commit/6526324a4763a9e5834a7c6389dd469e046b174c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39890521395/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5a93mr52v68pjh6jl05pcvrlpwpa2fmb-homeassistant-test-weheat-2026.10.2 \
  /nix/store/9mncg3wa1rpqxyzkik62jxsqppnx0lkn-python3.13-weheat-2026.9.3-dist \
  /nix/store/zvh8ygyrmmndmp9qms19kkjygq4sr7sh-python3.14-weheat-2026.9.3-dist \
  /nix/store/x5zahdp5cnmrfciwf7pc6kcc6b4blg7f-python3.14-weheat-2026.9.3 \
  /nix/store/ba4ay4r3xif23yn82h539dc0pjgcmi8i-python3.13-weheat-2026.9.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dr760bg19mxf3ri67hi5np7z7h3f18g8-python3.13-weheat-2026.9.3-dist \
  /nix/store/bbzpdrkaxwrgj9a0gjd6q273q4rpqzkz-python3.13-weheat-2026.9.3 \
  /nix/store/lb1fb45bw8bm176saj2gl40rirpk1mwl-python3.14-weheat-2026.9.3-dist \
  /nix/store/zfqqz45rqlqzwisixq6xssgyihf7aj6b-python3.14-weheat-2026.9.3 \
  /nix/store/wjs388qn2fbvpk9y2bxiizgxi1b4q972-homeassistant-test-weheat-2026.10.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ybk2xa8mkv4pabv7jjarn55z6han1hwh-python3.13-weheat-2026.9.3 \
  /nix/store/rx2hxf2s7ffnlpl5k0jzc85p5w8bh1fi-python3.14-weheat-2026.9.3-dist \
  /nix/store/s145ddnv9s3lqsnab0nx5789mh83psmm-python3.14-weheat-2026.9.3 \
  /nix/store/smc86c3ip18gqzxnak74xrgc9i4wrdid-python3.13-weheat-2026.9.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.weheat
- python313Packages.weheat
- tests.home-assistant-components.weheat

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.weheat
- python313Packages.weheat
- tests.home-assistant-components.weheat

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.weheat
- python314Packages.weheat
