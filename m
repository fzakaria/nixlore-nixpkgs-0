From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipatool: fix build with proxyVendor
Date: Mon, 13 Jul 2026 12:01:43 +0000
Message-ID: <541418.c4957713466@nixpkgs.nixlore.dev>
In-Reply-To: <541418@nixpkgs.nixlore.dev>
References: <541418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541418#issuecomment-4957713466
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 541418`
Commit: [`0158a688cd9710bee6e280c3ac4a3654cbea1c73`](https://github.com/NixOS/nixpkgs/commit/0158a688cd9710bee6e280c3ac4a3654cbea1c73) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0158a688cd9710bee6e280c3ac4a3654cbea1c73..pull/541418/head))
Merge: [`b143f8e2c59722f6f61d15c737852fce67e65a78`](https://github.com/NixOS/nixpkgs/commit/b143f8e2c59722f6f61d15c737852fce67e65a78)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/29248015160/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/8c6awz0nqq5gqrb7q9a65zd1gja5sngw-ipatool-2.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/9hf6ipfj0zaazy99kn2vkp6z848b46ah-ipatool-2.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ipatool

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ipatool

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- ipatool
