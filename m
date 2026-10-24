From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat10: 10.1.57 -> 10.1.61
Date: Sat, 24 Oct 2026 22:18:34 +0000
Message-ID: <554849.c6390237615@nixpkgs.nixlore.dev>
In-Reply-To: <554849@nixpkgs.nixlore.dev>
References: <554849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554849#issuecomment-6390237615
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554849`
Commit: [`61b8cbb6a6ac4e9eb4bc5839c697839ebb65bc65`](https://github.com/NixOS/nixpkgs/commit/61b8cbb6a6ac4e9eb4bc5839c697839ebb65bc65) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/61b8cbb6a6ac4e9eb4bc5839c697839ebb65bc65..pull/554849/head))
Merge: [`5bade04b0981b796cdee7d65701db7f51e4c0028`](https://github.com/NixOS/nixpkgs/commit/5bade04b0981b796cdee7d65701db7f51e4c0028)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40137034542/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0hwgk0djzilz4lc3knbim8r5md5syr1v-apache-tomcat-10.1.61-webapps \
  /nix/store/gqcxpkz5909g8wz95ckpmc40dpmav2ap-apache-tomcat-10.1.61
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qzin2clkb2m2zh2xv0ivwmwsll1byd4n-apache-tomcat-10.1.61 \
  /nix/store/nr2cywjy2232ikiywmidgcks6x74z0vc-apache-tomcat-10.1.61-webapps
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j6d9j162vc6xcc2n94kgjciyvm3gwrx9-apache-tomcat-10.1.61 \
  /nix/store/456h3761pcyvhymnxd360zyzxjvb1m40-apache-tomcat-10.1.61-webapps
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
