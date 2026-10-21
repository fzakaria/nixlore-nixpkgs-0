From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzbench: 2.3 -> 2.4
Date: Wed, 21 Oct 2026 22:42:11 +0000
Message-ID: <567616.c6328170533@nixpkgs.nixlore.dev>
In-Reply-To: <567616@nixpkgs.nixlore.dev>
References: <567616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567616#issuecomment-6328170533
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567616`
Commit: [`dbad51feb53fea5dd7e0ff02854257b4ec92b49e`](https://github.com/NixOS/nixpkgs/commit/dbad51feb53fea5dd7e0ff02854257b4ec92b49e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dbad51feb53fea5dd7e0ff02854257b4ec92b49e..pull/567616/head))
Merge: [`585609a9b0ff76dad0ca48c9038beb73bef227b4`](https://github.com/NixOS/nixpkgs/commit/585609a9b0ff76dad0ca48c9038beb73bef227b4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39687745665/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ywvn7504gh6ig78vg13nqjcq6gsqhgss-lzbench-2.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vwjb53fh1ky9nzvrhjphkjlijhj37h38-lzbench-2.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q5b564qpni3wkm81v34vr58kqz5js42c-lzbench-2.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lzbench

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lzbench

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lzbench
