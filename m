From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhighscore: 0-unstable-2026-04-01 -> 0-unstable-2026-11-17
Date: Wed, 04 Nov 2026 08:27:29 +0000
Message-ID: <536193.c6626259031@nixpkgs.nixlore.dev>
In-Reply-To: <536193@nixpkgs.nixlore.dev>
References: <536193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536193#issuecomment-6626259031
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 536193`
Commit: [`295eeb0f08a9f0fa6188978c1e119513adc1e7b2`](https://github.com/NixOS/nixpkgs/commit/295eeb0f08a9f0fa6188978c1e119513adc1e7b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/295eeb0f08a9f0fa6188978c1e119513adc1e7b2..pull/536193/head))
Merge: [`c3467f01e6bf8fc3cfabe4b30961737ca24cb247`](https://github.com/NixOS/nixpkgs/commit/c3467f01e6bf8fc3cfabe4b30961737ca24cb247)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41797855897/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/na91wl91pla19hp1vdi7zkxmawv8j9hw-highscore-mgba-0-unstable-2026-06-19-dev \
  /nix/store/8f7arpql0997sncixwmsnpfya2496q2w-highscore-stella-0-unstable-2026-06-01 \
  /nix/store/ciqhz16ffqn5ap34nbplbl1ch8dvbqyd-highscore-blastem-0-unstable-2025-06-28 \
  /nix/store/824i0jik54ngwq9zw8hkzjlfqrv15qsc-highscore-mgba-0-unstable-2026-06-19 \
  /nix/store/ldg9cxv3n4170pl0a3kq23g146fzdmpv-highscore-gearsystem-0-unstable-2026-01-02 \
  /nix/store/75jj7dz0f5lf983yh86q1kn73nhx7vbv-highscore-mgba-0-unstable-2026-06-19-doc \
  /nix/store/ayymxqdjz29c9v00qb4vcvl9bazzz0qs-highscore-desmume-0-unstable-2025-09-21 \
  /nix/store/fjmf2yjjw096xs1qlfg9niqmkq8yggy1-libhighscore-0-unstable-2026-10-25
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q2jy8blxhz6nk0fi2n4s9q76gywcn76i-highscore-mgba-0-unstable-2026-06-19 \
  /nix/store/lvazkgzxiq5xvwnmlf41dxn7cmrlmhk7-highscore-stella-0-unstable-2026-06-01 \
  /nix/store/8w1cpjz4m0i6sf9bpvkagxx186fqbvik-highscore-gearsystem-0-unstable-2026-01-02 \
  /nix/store/jf0y8qxs6cd7b2b3qx6pvkxqq4syafym-highscore-mgba-0-unstable-2026-06-19-doc \
  /nix/store/hhxxqsfwlkq4bkz9wd9payw2pdxjpgl7-highscore-desmume-0-unstable-2025-09-21 \
  /nix/store/zh2rpjs9iaxyrlcpjr5bn4mnsczirhga-libhighscore-0-unstable-2026-10-25 \
  /nix/store/v5qwrvjkl2gxgcrr9shl55ca5znlm631-highscore-mgba-0-unstable-2026-06-19-dev
```
---
### `x86_64-linux`

  :x: 8 packages failed to build:

- highscore-bsnes
- highscore-mednafen
- highscore-nestopia
- highscore-prosystem
- highscore-sameboy
- highscore-unwrapped
- highscore-mupen64plus
- highscore

  :white_check_mark: 6 packages built:

- highscore-blastem
- highscore-gearsystem
- highscore-mgba
- highscore-desmume
- highscore-stella
- libhighscore

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- highscore-bsnes
- highscore-mednafen
- highscore-nestopia
- highscore-prosystem
- highscore-sameboy
- highscore-unwrapped
- highscore

  :white_check_mark: 5 packages built:

- highscore-gearsystem
- highscore-mgba
- highscore-stella
- highscore-desmume
- libhighscore
