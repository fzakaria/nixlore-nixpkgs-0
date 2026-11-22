From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 5.6.0 -> 5.8.2
Date: Sun, 22 Nov 2026 09:18:57 +0000
Message-ID: <591560.c7077069982@nixpkgs.nixlore.dev>
In-Reply-To: <591560@nixpkgs.nixlore.dev>
References: <591560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591560#issuecomment-7077069982
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591560`
Commit: [`617701f809f342e6e21817bf6af8d1d52fbe1afc`](https://github.com/NixOS/nixpkgs/commit/617701f809f342e6e21817bf6af8d1d52fbe1afc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/617701f809f342e6e21817bf6af8d1d52fbe1afc..pull/591560/head))
Merge: [`e1f6b69205d31fd3cb4d0ef5a8e9df8fc96162a1`](https://github.com/NixOS/nixpkgs/commit/e1f6b69205d31fd3cb4d0ef5a8e9df8fc96162a1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45005768730/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z6rl573nqxax9halm9mglavfdkscp51y-lego-5.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i4j650pb6xxbka3f4bfkyp9ssl8ysq9i-lego-5.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4pl8z68wclfzlg3yvb3z8vhgrnrr16dg-lego-5.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lego

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lego

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lego
