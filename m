From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.allure-python-commons-test: 2.16.0 -> 2.16.2
Date: Sun, 25 Oct 2026 09:09:57 +0000
Message-ID: <578224.c6395776390@nixpkgs.nixlore.dev>
In-Reply-To: <578224@nixpkgs.nixlore.dev>
References: <578224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578224#issuecomment-6395776390
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578224`
Commit: [`24028b8fc620b0b24becbcc001fb94a51ae17e0b`](https://github.com/NixOS/nixpkgs/commit/24028b8fc620b0b24becbcc001fb94a51ae17e0b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24028b8fc620b0b24becbcc001fb94a51ae17e0b..pull/578224/head))
Merge: [`054d704bf9d45311c6b732a8ba1c6bb4d443447d`](https://github.com/NixOS/nixpkgs/commit/054d704bf9d45311c6b732a8ba1c6bb4d443447d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40178433235/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jn6d3xgbb4gg6bzd7qz8xsxlrd087ims-python3.13-allure-python-commons-test-2.16.2-dist \
  /nix/store/34cx992bizx5v1g16i3d5370zbiz9wlw-python3.14-allure-python-commons-test-2.16.2-dist \
  /nix/store/q4pxc40d75zly4zr8kknn4mjbmpgfdif-python3.13-allure-python-commons-test-2.16.2 \
  /nix/store/bgpjdslvcryb9z8mb5c5553kwp324aml-python3.14-allure-python-commons-test-2.16.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nzdki6lls59ra58qy2k0y53gnlb4xk4l-python3.14-allure-python-commons-test-2.16.2-dist \
  /nix/store/n30zdz1z6invsnqzjzqw4iz9kylbmg0h-python3.14-allure-python-commons-test-2.16.2 \
  /nix/store/0qcb0g565hmdvw7svx91fg6i40s2nw54-python3.13-allure-python-commons-test-2.16.2-dist \
  /nix/store/cvbq9xid8h32hxj493ggyq0ncjl7n39g-python3.13-allure-python-commons-test-2.16.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kfjbhrdd76lcd6dpaam3c8v7aa0qnann-python3.14-allure-python-commons-test-2.16.2-dist \
  /nix/store/sdsv2pj2gv6l3cn3nhxa1x3c6dlcy5jb-python3.13-allure-python-commons-test-2.16.2 \
  /nix/store/9190r18gw2c3dvma6n8i5m9iqcm2l1px-python3.13-allure-python-commons-test-2.16.2-dist \
  /nix/store/zdyphqpxm2kr1kbll88nb7vz5zb7n7fs-python3.14-allure-python-commons-test-2.16.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.allure-python-commons-test
- python314Packages.allure-python-commons-test

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.allure-python-commons-test
- python313Packages.allure-python-commons-test

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.allure-python-commons-test
- python314Packages.allure-python-commons-test
