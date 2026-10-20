From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headson: init at 0.17.1
Date: Tue, 20 Oct 2026 05:06:21 +0000
Message-ID: <457950.c6283835054@nixpkgs.nixlore.dev>
In-Reply-To: <457950@nixpkgs.nixlore.dev>
References: <457950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457950#issuecomment-6283835054
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 457950`
Commit: [`3b6937415ccdc7e504edbf56d1360299f63d1f04`](https://github.com/NixOS/nixpkgs/commit/3b6937415ccdc7e504edbf56d1360299f63d1f04) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3b6937415ccdc7e504edbf56d1360299f63d1f04..pull/457950/head))
Merge: [`2aa121abcbbc02d1c6dbaa8c17a5882c12045614`](https://github.com/NixOS/nixpkgs/commit/2aa121abcbbc02d1c6dbaa8c17a5882c12045614)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39370009612/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4zgc984kkfpyrsqcs4z1753svsmd6gjv-headson-0.17.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3svdh8k3bb5jbp8jfib8ib5jgpnx22pa-headson-0.17.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jj1z6p03a9p6arad8xqsi7yw8m5s20lj-headson-0.17.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- headson

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- headson

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- headson
