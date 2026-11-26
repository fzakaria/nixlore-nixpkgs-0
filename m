From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scaleway: 2.12.0 -> 2.13.0
Date: Thu, 26 Nov 2026 02:20:01 +0000
Message-ID: <593140.c7180701501@nixpkgs.nixlore.dev>
In-Reply-To: <593140@nixpkgs.nixlore.dev>
References: <593140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593140#issuecomment-7180701501
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593140`
Commit: [`e38cd647ada379300dd390830e8822d29e2bdfee`](https://github.com/NixOS/nixpkgs/commit/e38cd647ada379300dd390830e8822d29e2bdfee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e38cd647ada379300dd390830e8822d29e2bdfee..pull/593140/head))
Merge: [`64072a53413b5de5b2c8aafbbf0510fed52a4377`](https://github.com/NixOS/nixpkgs/commit/64072a53413b5de5b2c8aafbbf0510fed52a4377)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45739889679/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qaz6bm4bplz6v8rs0m0h2vzxw79qigzm-prowler-5.52.0-dist \
  /nix/store/a7j7szhfsngzka2rl10mbch4x2vdhhcb-python3.13-scaleway-2.13.0-dist \
  /nix/store/qpp8ha1s5q6wcxw8jzl480ibcy2xl23a-python3.14-scaleway-2.13.0 \
  /nix/store/pq5pcn5pan07msglpmpf41dvqwc9wybh-prowler-5.52.0 \
  /nix/store/43njgaphi5qsdivnpqq4c1m4ji7mpfn7-python3.13-scaleway-2.13.0 \
  /nix/store/wnjpjwjpkin3s4sdll04kylj6d4wg4iv-python3.14-scaleway-2.13.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0km34828rhppg2k9qbn18r2lfv16l120-python3.14-scaleway-2.13.0 \
  /nix/store/x4k1758sdvk87f02zhkzfnz0caqvv2ni-prowler-5.52.0-dist \
  /nix/store/gbzmxvpwaixgchxz66nlhg3cyykd39cl-python3.13-scaleway-2.13.0 \
  /nix/store/nwv6mqm8bw84ksjqxbby6ix0clyvz8cv-python3.13-scaleway-2.13.0-dist \
  /nix/store/dfx4zxpp5rs1mmxfiihhhidlfhimzzd8-prowler-5.52.0 \
  /nix/store/k3npwgzgwnidw6kxi9lmb0wg9bzgmfk1-python3.14-scaleway-2.13.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/533ldjf0jngkh038rz823c700i5wzbnf-python3.14-scaleway-2.13.0 \
  /nix/store/lia73z3x3j56x9vmp88vdxv608hqdl09-python3.14-scaleway-2.13.0-dist \
  /nix/store/1b5wn2gs9yhn95acl6qawga0yyj4w9xb-python3.13-scaleway-2.13.0-dist \
  /nix/store/fzpjw1l19v81svpassv0575czl364d62-prowler-5.52.0-dist \
  /nix/store/3d7z0mmxx58l83zzrnbp3p0l1a1xls77-prowler-5.52.0 \
  /nix/store/g5fz483s4j7fi6lrwx6pjlyv1l805wyi-python3.13-scaleway-2.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.scaleway
- python313Packages.scaleway
- prowler

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.scaleway
- python314Packages.scaleway
- prowler

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- prowler
- python313Packages.scaleway
- python314Packages.scaleway
