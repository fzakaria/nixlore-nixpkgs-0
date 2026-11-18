From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octodns-providers.cloudflare: 1.2.0 -> 2.0.1
Date: Wed, 18 Nov 2026 20:20:16 +0000
Message-ID: <589766.c6990481759@nixpkgs.nixlore.dev>
In-Reply-To: <589766@nixpkgs.nixlore.dev>
References: <589766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589766#issuecomment-6990481759
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589766`
Commit: [`22d1ff97980028ba1e717afdcfb5a991312c38ad`](https://github.com/NixOS/nixpkgs/commit/22d1ff97980028ba1e717afdcfb5a991312c38ad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22d1ff97980028ba1e717afdcfb5a991312c38ad..pull/589766/head))
Merge: [`a415adaa820f705402ca05d8327270511a317053`](https://github.com/NixOS/nixpkgs/commit/a415adaa820f705402ca05d8327270511a317053)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44387598413/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v2xqjgkfh39b2rb60c38hs56zk43iybc-python3.14-octodns-cloudflare-2.0.0 \
  /nix/store/32sw3sl33c4cxx4h80vpczin187s0yrd-python3.14-octodns-cloudflare-2.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gh7m1d6mrxlgzdk1vz91x5i78wmz5fd6-python3.14-octodns-cloudflare-2.0.0-dist \
  /nix/store/a4l6z8sl6wfzgh0grcgz6hk2jd4ymsqv-python3.14-octodns-cloudflare-2.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iywyd60ywc7g43ja5cj3w11zb52mm3dr-python3.14-octodns-cloudflare-2.0.0-dist \
  /nix/store/xrgw2kr5g1dz36g7prns5fx3m4bhaqyz-python3.14-octodns-cloudflare-2.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- octodns-providers.cloudflare

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- octodns-providers.cloudflare

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- octodns-providers.cloudflare
