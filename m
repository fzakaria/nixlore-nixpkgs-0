From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gearboy: 3.8.21 -> 3.8.22
Date: Sun, 29 Nov 2026 00:33:15 +0000
Message-ID: <594692.c7248192462@nixpkgs.nixlore.dev>
In-Reply-To: <594692@nixpkgs.nixlore.dev>
References: <594692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594692#issuecomment-7248192462
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594692`
Commit: [`79ad2c3ba14285a121733d78c62509793f37cf43`](https://github.com/NixOS/nixpkgs/commit/79ad2c3ba14285a121733d78c62509793f37cf43) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/79ad2c3ba14285a121733d78c62509793f37cf43..pull/594692/head))
Merge: [`5e7d0d55cba7d4bb28efe97728cc4906820b5885`](https://github.com/NixOS/nixpkgs/commit/5e7d0d55cba7d4bb28efe97728cc4906820b5885)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46205161098/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ma85c34ys80ac8kb4s18b3rxswx8lf2c-gearboy-3.8.22
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3xx5c10irry3x8ayrilaml6ahq6gf40n-gearboy-3.8.22
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4vpk0qyiqizfbwxihdrcqgmdlq02kffc-gearboy-3.8.22
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gearboy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gearboy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gearboy
