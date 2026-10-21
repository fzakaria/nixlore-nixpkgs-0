From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-texttospeech: 2.37.0 -> 2.38.0
Date: Wed, 21 Oct 2026 01:51:58 +0000
Message-ID: <571484.c6306040872@nixpkgs.nixlore.dev>
In-Reply-To: <571484@nixpkgs.nixlore.dev>
References: <571484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571484#issuecomment-6306040872
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 571484`
Commit: [`30f0e861b3431d196b380b01793100e0344aacac`](https://github.com/NixOS/nixpkgs/commit/30f0e861b3431d196b380b01793100e0344aacac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30f0e861b3431d196b380b01793100e0344aacac..pull/571484/head))
Merge: [`71593ddbeead800b23d500bc9eb69ee826fc399a`](https://github.com/NixOS/nixpkgs/commit/71593ddbeead800b23d500bc9eb69ee826fc399a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39529291341/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5p93c5yqp8f151q9rj6b1s83qin2rdr4-python3.14-google-cloud-texttospeech-2.38.0-dist \
  /nix/store/40n3k3zs0b5lcx10czpl26yjb76qxkvz-python3.13-google-cloud-texttospeech-2.38.0 \
  /nix/store/p5x1srjf6rxss8627nbjakq3idm61w9j-homeassistant-test-google_cloud-2026.10.2 \
  /nix/store/v6xnhvlyzraxg366h6pwqjcnl55hiz81-python3.13-google-cloud-texttospeech-2.38.0-dist \
  /nix/store/i5safinf4kdd4rayjby591c258ykcjam-python3.14-google-cloud-texttospeech-2.38.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fb916zfk4vyp5z85f4fzfinz79hsnncl-python3.13-google-cloud-texttospeech-2.38.0-dist \
  /nix/store/65h2h58x80c4wsv9ijsnwzynygaban8b-homeassistant-test-google_cloud-2026.10.2 \
  /nix/store/z5s4z6dqiqm9agrlqnar0m499b1r9341-python3.14-google-cloud-texttospeech-2.38.0 \
  /nix/store/nj7sjkjp9627k8j0kfc56ynlgbg4nswb-python3.14-google-cloud-texttospeech-2.38.0-dist \
  /nix/store/6fjcnzs4frs0a64x71wj411n34vp3bqr-python3.13-google-cloud-texttospeech-2.38.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mmgfbj48mra623kvghfyl93k2zhwj6p5-python3.13-google-cloud-texttospeech-2.38.0-dist \
  /nix/store/gkgha2h5bb4rpqzi32k3mc61mc5aqkin-python3.14-google-cloud-texttospeech-2.38.0 \
  /nix/store/ydq7733mgkh0asv244xvy935di7ss3lm-python3.14-google-cloud-texttospeech-2.38.0-dist \
  /nix/store/ny01zin5lfpfkf1aqyr3fnkkzha5cxd5-python3.13-google-cloud-texttospeech-2.38.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.google-cloud-texttospeech
- python314Packages.google-cloud-texttospeech
- tests.home-assistant-components.google_cloud

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.google-cloud-texttospeech
- python313Packages.google-cloud-texttospeech
- tests.home-assistant-components.google_cloud

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.google-cloud-texttospeech
- python314Packages.google-cloud-texttospeech
