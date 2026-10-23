From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] percona-server: 8.4.10-10 -> 8.4.11-11
Date: Fri, 23 Oct 2026 06:15:00 +0000
Message-ID: <557044.c6358737947@nixpkgs.nixlore.dev>
In-Reply-To: <557044@nixpkgs.nixlore.dev>
References: <557044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557044#issuecomment-6358737947
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557044`
Commit: [`35fa9e2824863089c55d6358914bb54247653346`](https://github.com/NixOS/nixpkgs/commit/35fa9e2824863089c55d6358914bb54247653346) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35fa9e2824863089c55d6358914bb54247653346..pull/557044/head))
Merge: [`5ad20126b298abbcf2d3985d711e49f1ac476c1f`](https://github.com/NixOS/nixpkgs/commit/5ad20126b298abbcf2d3985d711e49f1ac476c1f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39905682418/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2f18cripfslx4g2sxh56r0b8lcwj3ihj-percona-server-8.4.11-11 \
  /nix/store/imhhszakvgkjx95cm06i7slqzfnssb23-percona-server-8.4.11-11-man \
  /nix/store/zhcc3acp9j1agis9znvw0wkhcafddm58-percona-server-8.4.11-11-static
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8i5r8lw0v76k6b46z3caljds4zrc8psb-percona-server-8.4.11-11 \
  /nix/store/ngfp6i688vn5z4sxinwibc94fmri4qjv-percona-server-8.4.11-11-man \
  /nix/store/wpf31qpr15gmagbn44syk1r75qwj6say-percona-server-8.4.11-11-static
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pd0ym4vdyx0qwlmdvsv9yhymjvwd86mh-percona-server-8.4.11-11-man \
  /nix/store/1529y2zbibxxd60vbvgwsms038wivpzq-percona-server-8.4.11-11-static \
  /nix/store/cgjfszaglbixnm8q7ficfdrfp7gc7hbr-percona-server-8.4.11-11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- percona-server (percona-server_8_4)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- percona-server (percona-server_8_4)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- percona-server (percona-server_8_4)
