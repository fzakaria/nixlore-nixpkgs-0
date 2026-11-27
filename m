From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyeffects: 8.3.2 -> 8.3.3
Date: Fri, 27 Nov 2026 10:32:56 +0000
Message-ID: <593959.c7216018367@nixpkgs.nixlore.dev>
In-Reply-To: <593959@nixpkgs.nixlore.dev>
References: <593959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593959#issuecomment-7216018367
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593959`
Commit: [`da92973a40dd91c9e8900236666a24f73e7e653a`](https://github.com/NixOS/nixpkgs/commit/da92973a40dd91c9e8900236666a24f73e7e653a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/da92973a40dd91c9e8900236666a24f73e7e653a..pull/593959/head))
Merge: [`e981e0f79f855ae8789682980c778b059f54f48c`](https://github.com/NixOS/nixpkgs/commit/e981e0f79f855ae8789682980c778b059f54f48c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45981408614/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3v4smmqz15j89fhr40kk4wydn8vcmkv4-easyeffects-8.3.3-debug \
  /nix/store/fkj3jbd7zp2gaqx6jpafiv5ypll0blna-gnome-shell-extension-easyeffects-preset-selector-31 \
  /nix/store/lphpphj4kr4kjih5bx3n5hhc8fbcas9v-easyeffects-8.3.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c10h2dg8mgcjpnn0p8fy6m2pss8g4wpf-easyeffects-8.3.3-debug \
  /nix/store/hcpmq42pl0g3kgl4afga4sq7bhhjpfz1-easyeffects-8.3.3 \
  /nix/store/1i13fgcd159vil1xxqyzgpf0vazxgwiy-gnome-shell-extension-easyeffects-preset-selector-31
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- easyeffects
- gnomeExtensions.easyeffects-preset-selector

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- easyeffects
- gnomeExtensions.easyeffects-preset-selector
