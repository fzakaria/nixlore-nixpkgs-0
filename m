From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat9: 9.0.120 -> 9.0.123
Date: Fri, 23 Oct 2026 09:23:49 +0000
Message-ID: <554361.c6361731774@nixpkgs.nixlore.dev>
In-Reply-To: <554361@nixpkgs.nixlore.dev>
References: <554361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554361#issuecomment-6361731774
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554361`
Commit: [`b368535fac7ae8424bfae9fce112f95d0c28d0d5`](https://github.com/NixOS/nixpkgs/commit/b368535fac7ae8424bfae9fce112f95d0c28d0d5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b368535fac7ae8424bfae9fce112f95d0c28d0d5..pull/554361/head))
Merge: [`88a06f80de87cc1c472ecf90f7fe3258f29805b8`](https://github.com/NixOS/nixpkgs/commit/88a06f80de87cc1c472ecf90f7fe3258f29805b8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39929676593/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s9xskrmhqfl3h1gzj5h3icvw0j98qkf0-apache-tomcat-9.0.123 \
  /nix/store/lq2zhwnh0682rwlk17ckzjjn596cnll7-apache-tomcat-9.0.123-webapps
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9h3rivl83vmjrhdqva50gacz2aqy6m3r-apache-tomcat-9.0.123-webapps \
  /nix/store/pwaccvc0q6gx209h973m4y3vdmlbmmic-apache-tomcat-9.0.123
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bpvhhvqnjgan5aa53c7dwpydnlcr6h5q-apache-tomcat-9.0.123-webapps \
  /nix/store/77r5c0mg38acypd5cn5y2f388jfrd2ck-apache-tomcat-9.0.123
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tomcat9

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tomcat9

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tomcat9
