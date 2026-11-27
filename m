From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] b3sum: 1.8.7 -> 1.8.9
Date: Fri, 27 Nov 2026 04:02:36 +0000
Message-ID: <593914.c7209472576@nixpkgs.nixlore.dev>
In-Reply-To: <593914@nixpkgs.nixlore.dev>
References: <593914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593914#issuecomment-7209472576
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593914`
Commit: [`dc3815247307453013437bdaf32432ba3bcf643b`](https://github.com/NixOS/nixpkgs/commit/dc3815247307453013437bdaf32432ba3bcf643b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc3815247307453013437bdaf32432ba3bcf643b..pull/593914/head))
Merge: [`523ef62aef2beaa9ec24ad74893bfd91ed83068f`](https://github.com/NixOS/nixpkgs/commit/523ef62aef2beaa9ec24ad74893bfd91ed83068f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45937026792/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2z18rsjy9jhajq52pllzd770dfi1g297-b3sum-1.8.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mw5566n9mfydrvz5fchs1d87inljc32q-b3sum-1.8.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dpwcn86xkssy257rk3q8p5m8qf5hkk1m-b3sum-1.8.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- b3sum

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- b3sum

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- b3sum
