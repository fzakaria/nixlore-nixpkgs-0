From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paper-age: 1.5.0 -> 1.6.1
Date: Fri, 27 Nov 2026 06:07:12 +0000
Message-ID: <593375.c7211233542@nixpkgs.nixlore.dev>
In-Reply-To: <593375@nixpkgs.nixlore.dev>
References: <593375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593375#issuecomment-7211233542
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593375`
Commit: [`03c9b5685493fe41eff8d20c7d46436c3e52433c`](https://github.com/NixOS/nixpkgs/commit/03c9b5685493fe41eff8d20c7d46436c3e52433c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/03c9b5685493fe41eff8d20c7d46436c3e52433c..pull/593375/head))
Merge: [`095a7dbc920c71607ebb5ad56ce31a9244c0726a`](https://github.com/NixOS/nixpkgs/commit/095a7dbc920c71607ebb5ad56ce31a9244c0726a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45948735871/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hglsg5zszr07dlx0q7wjnawwllg7b2c7-paper-age-1.6.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sblajlw6a90w2cnhbhrg6kj16jg8v37x-paper-age-1.6.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3nb59m5y749b65kb7hfh6cq2gqy56z7r-paper-age-1.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- paper-age

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- paper-age

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- paper-age
