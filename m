From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydsdl: 1.22.2 -> 1.25.0
Date: Sat, 31 Oct 2026 13:34:07 +0000
Message-ID: <483854.c6544044489@nixpkgs.nixlore.dev>
In-Reply-To: <483854@nixpkgs.nixlore.dev>
References: <483854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483854#issuecomment-6544044489
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 483854 --eval local`
Commit: [`5c8a4f416e4681bb85785afc3cdbc76503719033`](https://github.com/NixOS/nixpkgs/commit/5c8a4f416e4681bb85785afc3cdbc76503719033) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c8a4f416e4681bb85785afc3cdbc76503719033..pull/483854/head))
Merge: [`e1cfcda3747563b0353601eca559d135984e87c0`](https://github.com/NixOS/nixpkgs/commit/e1cfcda3747563b0353601eca559d135984e87c0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41204036952/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/myyvhf8fcgk3nx0bm2jhbw1i8mz806x3-python3.14-pydsdl-1.25.0 \
  /nix/store/2mc27pg3sq1cjlk3psk3cxn9yhm6yl89-python3.14-pydsdl-1.25.0-dist \
  /nix/store/vmw29myvnhq8a2s2r065xraq42if80n3-python3.13-pydsdl-1.25.0 \
  /nix/store/kj2ckrc90d217rjc3l7f6467rnzfvl6h-python3.14-nunavut-2.3.1-dist \
  /nix/store/w2hw8n7gji7k0j3glhda5zad2iwp7rmd-python3.14-nunavut-2.3.1 \
  /nix/store/hvpf77bi748c543clrisay12l9jkqjj4-python3.13-nunavut-2.3.1 \
  /nix/store/449x1ij0ms9pgs42kafnhmdakjk0jf82-python3.13-pydsdl-1.25.0-dist \
  /nix/store/vpywkv9pgzinaimzhh02x6v7y804kzyg-python3.13-nunavut-2.3.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7i88ssmvjfigq4ivm54mpj57nqp9bp48-python3.14-pydsdl-1.25.0-dist \
  /nix/store/kgx6y5ah0p5k5hbjxip06i8ma78jvhnz-python3.13-pydsdl-1.25.0-dist \
  /nix/store/w61qbwdxrrjj9kjslj9i113hxrxbf97z-python3.14-pydsdl-1.25.0 \
  /nix/store/v7vwcw0i8s0hyh2ph759iw77fvkjwhsf-python3.14-nunavut-2.3.1-dist \
  /nix/store/wa7jw80yvzpa0kgvib7sn3w4hd1ab3dv-python3.13-pydsdl-1.25.0 \
  /nix/store/wpva88f60f33g5axijr1d2znajjxf5a9-python3.13-nunavut-2.3.1-dist \
  /nix/store/92aacx8h9nmqanhbg6jxbnr5fxsks387-python3.14-nunavut-2.3.1 \
  /nix/store/kbvjmz0ibpfaymzvvdnbqj8lqna8w19w-python3.13-nunavut-2.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lyrh0gdir05xya0d1hpxbh8121vk5nnq-python3.14-pydsdl-1.25.0-dist \
  /nix/store/q5prsrbfs1pd2shylvqbc6zbdh980v7b-python3.13-nunavut-2.3.1-dist \
  /nix/store/kb3zz5fm5gng22jhx5ndll7n17di4g2g-python3.13-pydsdl-1.25.0-dist \
  /nix/store/zcxk9wiabsn7y989sx8rxkwncmcavnaq-python3.13-nunavut-2.3.1 \
  /nix/store/l9f5kw1s5il5fgc918qs0w20sihlsi59-python3.14-nunavut-2.3.1 \
  /nix/store/p4rn1pfwg7k97b6rsk3c7kqb5mgjzx9x-python3.14-nunavut-2.3.1-dist \
  /nix/store/yvy9hjbpa68gf50sad91l9y5fxiz5gvj-python3.14-pydsdl-1.25.0 \
  /nix/store/0hqypn1xyb42gvfpdfgw4dr1qhhc4s04-python3.13-pydsdl-1.25.0
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python314Packages.pycyphal
- python313Packages.pycyphal
- yakut

  :white_check_mark: 4 packages built:

- python313Packages.pydsdl
- python314Packages.nunavut
- python313Packages.nunavut
- python314Packages.pydsdl

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- python314Packages.pycyphal
- yakut
- python313Packages.pycyphal

  :white_check_mark: 4 packages built:

- python313Packages.pydsdl
- python314Packages.nunavut
- python313Packages.nunavut
- python314Packages.pydsdl

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- python313Packages.pycyphal
- python314Packages.pycyphal
- yakut

  :white_check_mark: 4 packages built:

- python313Packages.nunavut
- python313Packages.pydsdl
- python314Packages.nunavut
- python314Packages.pydsdl
