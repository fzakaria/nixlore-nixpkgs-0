From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat10: 10.1.57 -> 10.1.61
Date: Fri, 23 Oct 2026 07:57:43 +0000
Message-ID: <554849.c6360281117@nixpkgs.nixlore.dev>
In-Reply-To: <554849@nixpkgs.nixlore.dev>
References: <554849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554849#issuecomment-6360281117
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554849`
Commit: [`3bebc8c37a434cf49f78f33c464b106aa9a6dcde`](https://github.com/NixOS/nixpkgs/commit/3bebc8c37a434cf49f78f33c464b106aa9a6dcde) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3bebc8c37a434cf49f78f33c464b106aa9a6dcde..pull/554849/head))
Merge: [`845de18b8a769594b14332aebd747c0422f32ef0`](https://github.com/NixOS/nixpkgs/commit/845de18b8a769594b14332aebd747c0422f32ef0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39920811404/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/89z8vqfy8wblfzq492kil9zz076pcn7c-apache-tomcat-10.1.60-webapps \
  /nix/store/2mq0zl3djnmy7mj2nvrjkw3w6ixp75sj-apache-tomcat-10.1.60
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hczk4avy8ac7zkpkjaz3a5br1xcz0nii-apache-tomcat-10.1.60 \
  /nix/store/kgfbjkykg9q7mcici76cjls56nr4wc0b-apache-tomcat-10.1.60-webapps
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qyfvbzplam65rzns45k9pfdx1rp5fhv4-apache-tomcat-10.1.60 \
  /nix/store/wk3yr4bnwwnyvyw1svs29acqk95d6p5g-apache-tomcat-10.1.60-webapps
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
