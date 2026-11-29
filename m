From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcx: 1.8.0 -> 1.9.1
Date: Sun, 29 Nov 2026 10:04:38 +0000
Message-ID: <594941.c7254191438@nixpkgs.nixlore.dev>
In-Reply-To: <594941@nixpkgs.nixlore.dev>
References: <594941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594941#issuecomment-7254191438
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594941`
Commit: [`11e7f30ffedf97fee2afd5fe77655fc5faa68200`](https://github.com/NixOS/nixpkgs/commit/11e7f30ffedf97fee2afd5fe77655fc5faa68200) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/11e7f30ffedf97fee2afd5fe77655fc5faa68200..pull/594941/head))
Merge: [`bcd3314294af2916a927dcb22a2791b898cef7ac`](https://github.com/NixOS/nixpkgs/commit/bcd3314294af2916a927dcb22a2791b898cef7ac)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46249312051/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zs212didbryh714rq25pivk9111pkfiq-gcx-1.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1s5x9b0bzz9hayg19xzwyyyzyma00fhq-gcx-1.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gcx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gcx

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gcx
