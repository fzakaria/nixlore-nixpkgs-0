From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat11: 11.0.24 -> 11.0.29
Date: Tue, 20 Oct 2026 03:11:39 +0000
Message-ID: <575086.c6282450930@nixpkgs.nixlore.dev>
In-Reply-To: <575086@nixpkgs.nixlore.dev>
References: <575086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575086#issuecomment-6282450930
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575086`
Commit: [`8e5b9bca865f1e44feca0a5127b75e9ce4624ef0`](https://github.com/NixOS/nixpkgs/commit/8e5b9bca865f1e44feca0a5127b75e9ce4624ef0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8e5b9bca865f1e44feca0a5127b75e9ce4624ef0..pull/575086/head))
Merge: [`0cfe084874a30dbd03057ec2ae2f4a7f29996ae6`](https://github.com/NixOS/nixpkgs/commit/0cfe084874a30dbd03057ec2ae2f4a7f29996ae6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39362456120/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a24p189bhqxqgw915837lpz4dsscbrb3-apache-tomcat-11.0.27 \
  /nix/store/jbn0jisah8ms8058rqg4dmyab5wn620c-apache-tomcat-11.0.27-webapps
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2xdf3ipk2552klwinf6ffvi19077k759-apache-tomcat-11.0.27-webapps \
  /nix/store/ms0hz0vhm796garyszm9k8l373pc24zl-apache-tomcat-11.0.27
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lp914bs8mf9l02sd57dpjbk2jglc4lpl-apache-tomcat-11.0.27-webapps \
  /nix/store/s3kwcj2mplqfz4rmpi30r2m911fcksn7-apache-tomcat-11.0.27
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
