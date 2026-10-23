From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat: 11.0.24 -> 11.0.26
Date: Fri, 23 Oct 2026 10:08:33 +0000
Message-ID: <554056.c6362499999@nixpkgs.nixlore.dev>
In-Reply-To: <554056@nixpkgs.nixlore.dev>
References: <554056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554056#issuecomment-6362499999
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554056`
Commit: [`6fed51a7a3d1f4a013ad42d1f636a813d821b801`](https://github.com/NixOS/nixpkgs/commit/6fed51a7a3d1f4a013ad42d1f636a813d821b801) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6fed51a7a3d1f4a013ad42d1f636a813d821b801..pull/554056/head))
Merge: [`0f71811b0501bf8281607ab4b906451c7a3e0e7a`](https://github.com/NixOS/nixpkgs/commit/0f71811b0501bf8281607ab4b906451c7a3e0e7a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39935753360/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gnx01sszj7c1dswwfm5g6l125z5n4fcq-apache-tomcat-11.0.26 \
  /nix/store/pmrd43ff531f3grpskwshwjnycmh21jf-apache-tomcat-11.0.26-webapps
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z8a4njx4ybjfwasjy652jmb3lfz7v3mp-apache-tomcat-11.0.26-webapps \
  /nix/store/x2npg44pn21k1l416gbzr3sh9vn9df7j-apache-tomcat-11.0.26
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n3akd4q0c5kqlwc0mf3mz7wsmaxn6v6p-apache-tomcat-11.0.26-webapps \
  /nix/store/xw39jgr99mgl7pad3fap9jsk8smr3f78-apache-tomcat-11.0.26
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tomcat (tomcat11)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tomcat (tomcat11)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tomcat (tomcat11)
