From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uiprotect: 25.0.0 -> 25.8.1
Date: Thu, 26 Nov 2026 04:02:19 +0000
Message-ID: <592820.c7182239090@nixpkgs.nixlore.dev>
In-Reply-To: <592820@nixpkgs.nixlore.dev>
References: <592820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592820#issuecomment-7182239090
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592820`
Commit: [`54eba27479b6f094f3e46a91780df3eca72385b3`](https://github.com/NixOS/nixpkgs/commit/54eba27479b6f094f3e46a91780df3eca72385b3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54eba27479b6f094f3e46a91780df3eca72385b3..pull/592820/head))
Merge: [`b36715d6085ef5a740a9b7ad496f15a7037a6d55`](https://github.com/NixOS/nixpkgs/commit/b36715d6085ef5a740a9b7ad496f15a7037a6d55)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45751915837/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/amc4ax2pza71zsw0qx46hbyv19shyk3q-python3.13-uiprotect-25.8.1 \
  /nix/store/6i9k78cbq9rl19hqzzzcxxk94hpdsnz9-unifi-protect-backup-0.11.0-dist \
  /nix/store/wwqrmsjrvgl7wi7145k2l9jlw9mdifxi-homeassistant-test-unifi_discovery-2026.11.3 \
  /nix/store/l4g02p894awndx3iw48nzk4ni9hnllwy-python3.13-uiprotect-25.8.1-dist \
  /nix/store/jd3xjvm54w7a37pxammfsdf7pas8pdc1-python3.14-uiprotect-25.8.1 \
  /nix/store/yi9gxh3bzpccb5c0qjhhanm0q880bp5v-python3.14-uiprotect-25.8.1-dist \
  /nix/store/8qza5v9vb6yw3wkb0fjry5n87pwkn64x-unifi-protect-backup-0.11.0 \
  /nix/store/wlg9315544i4xwa4j9j1f314riqivd6m-homeassistant-test-unifiprotect-2026.11.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4kdzvpbpxr97zicpy3y9p6k55dlvds7q-python3.13-uiprotect-25.8.1-dist \
  /nix/store/lm1km01zbpjs4py1ndrjvlv0jmdwhj6k-homeassistant-test-unifiprotect-2026.11.3 \
  /nix/store/fcd9yxq07pj0cvhpnkw3vvph9wjqbinz-unifi-protect-backup-0.11.0 \
  /nix/store/qav7fqr6pa34pn32h75q75ln7b4s33ds-unifi-protect-backup-0.11.0-dist \
  /nix/store/37plygq3mqbkd4z7a1iifv24n1x3gz0h-python3.14-uiprotect-25.8.1-dist \
  /nix/store/7slgdr79zi232hzwnnmm7cjrzx4ksqxa-python3.13-uiprotect-25.8.1 \
  /nix/store/x5xy75sbw9wa46j68c1niwqnmshkdazm-python3.14-uiprotect-25.8.1 \
  /nix/store/978gb9j1syi4xv1igzjzy3rr9gcvmha0-homeassistant-test-unifi_discovery-2026.11.3
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python314Packages.uiprotect
- python313Packages.uiprotect
- tests.home-assistant-components.unifiprotect
- tests.home-assistant-components.unifi_discovery
- unifi-protect-backup

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python314Packages.uiprotect
- python313Packages.uiprotect
- tests.home-assistant-components.unifiprotect
- tests.home-assistant-components.unifi_discovery
- unifi-protect-backup

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- python313Packages.uiprotect
- python314Packages.uiprotect
- unifi-protect-backup
