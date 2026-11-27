From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat10: 10.1.61 -> 10.1.62
Date: Fri, 27 Nov 2026 22:21:44 +0000
Message-ID: <594325.c7229263219@nixpkgs.nixlore.dev>
In-Reply-To: <594325@nixpkgs.nixlore.dev>
References: <594325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594325#issuecomment-7229263219
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594325`
Commit: [`2f0e746c3c35e30774352d9fa0059a02f8415cbf`](https://github.com/NixOS/nixpkgs/commit/2f0e746c3c35e30774352d9fa0059a02f8415cbf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f0e746c3c35e30774352d9fa0059a02f8415cbf..pull/594325/head))
Merge: [`a1d2c4d938c07d12303c11dda58e6401df0322e0`](https://github.com/NixOS/nixpkgs/commit/a1d2c4d938c07d12303c11dda58e6401df0322e0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46075650137/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iylg8xp6jr36bs826fkdvrz3f43zbaiy-apache-tomcat-10.1.62 \
  /nix/store/baqmnqpfjq921pi0y8pnrcr9hbvycfwv-apache-tomcat-10.1.62-webapps
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5qn5i819q4il0mm23mablpy5dsy47c9d-apache-tomcat-10.1.62-webapps \
  /nix/store/jvn7rbaqzmi7fy4x28fbbp52qjyl286l-apache-tomcat-10.1.62
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dbd10qiqihr881kfrz7rqkjqic714992-apache-tomcat-10.1.62 \
  /nix/store/90pdnwzppmgnrv46zs254imnq5pimg2y-apache-tomcat-10.1.62-webapps
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tomcat10

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tomcat10

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tomcat10
