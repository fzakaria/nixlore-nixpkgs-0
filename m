From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mariadb: 1.1.14 -> 1.1.15
Date: Thu, 22 Oct 2026 05:21:50 +0000
Message-ID: <573291.c6333396764@nixpkgs.nixlore.dev>
In-Reply-To: <573291@nixpkgs.nixlore.dev>
References: <573291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573291#issuecomment-6333396764
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573291`
Commit: [`f68e73128eae9f2ebfda6c74f229773710bf9f52`](https://github.com/NixOS/nixpkgs/commit/f68e73128eae9f2ebfda6c74f229773710bf9f52) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f68e73128eae9f2ebfda6c74f229773710bf9f52..pull/573291/head))
Merge: [`0f86ac87389bcf9bab131d4b8d303d22ce5d0e5e`](https://github.com/NixOS/nixpkgs/commit/0f86ac87389bcf9bab131d4b8d303d22ce5d0e5e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39434225263/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ivx9hqq6sq5g1pjnmzi3k1pikrd259gn-python3.14-mariadb-1.1.15 \
  /nix/store/yhbhrczwkq3zsxg25lhldpbzznd98kha-python3.13-mariadb-1.1.15-dist \
  /nix/store/ki60kf0ia369886zqaf6jz9hm5icg7n5-romm-5.2.0 \
  /nix/store/hnxv89mq18bmjqk9xkafy2b2zbqiqgna-python3.14-mariadb-1.1.15-dist \
  /nix/store/d1dngqp7k3phfm26hpiln8vzndrwnj59-python3.13-mariadb-1.1.15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9y28z4b6j7nwiicf51gskg861q1xhk1l-python3.13-mariadb-1.1.15-dist \
  /nix/store/7784ay9vkbszrn58239haswd53fib712-romm-5.2.0 \
  /nix/store/aj93k8d99hn25zy38h68xmndlmvxdhkm-python3.14-mariadb-1.1.15-dist \
  /nix/store/ly5rl74qa93sj3g6cp10s63mhvc1qddx-python3.13-mariadb-1.1.15 \
  /nix/store/423bj6cllqxgzhdm5fyb3mc87iwbyyiw-python3.14-mariadb-1.1.15
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3wxb41356fz6g5gvdmc292w51vi1c1f0-python3.13-mariadb-1.1.15 \
  /nix/store/92ip0hza1nlqxk3bjr69fpbjq1sjwwpc-python3.13-mariadb-1.1.15-dist \
  /nix/store/wdagj9wsryniai2rkbw3myfnlgs8vk9r-python3.14-mariadb-1.1.15 \
  /nix/store/rvjfh3ban79hj3pwxn7b868j2dzx9z3r-python3.14-mariadb-1.1.15-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.mariadb
- python313Packages.mariadb
- romm

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.mariadb
- python313Packages.mariadb
- romm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.mariadb
- python314Packages.mariadb
