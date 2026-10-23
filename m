From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patatt: 0.7.0 -> 0.8.0
Date: Fri, 23 Oct 2026 17:24:47 +0000
Message-ID: <546000.c6370729029@nixpkgs.nixlore.dev>
In-Reply-To: <546000@nixpkgs.nixlore.dev>
References: <546000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546000#issuecomment-6370729029
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 546000`
Commit: [`65c6d9351bc4a83b319db436916c00de6a30915b`](https://github.com/NixOS/nixpkgs/commit/65c6d9351bc4a83b319db436916c00de6a30915b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/65c6d9351bc4a83b319db436916c00de6a30915b..pull/546000/head))
Merge: [`19578a0504b76b87cfbd8f93713b400c1f06e272`](https://github.com/NixOS/nixpkgs/commit/19578a0504b76b87cfbd8f93713b400c1f06e272)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39992898662/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0v7ffvajhfzw4ymg66z99m1495294kjp-b4-0.15.2 \
  /nix/store/z31xcl3iddw6g26w1pi747p5qhymlz0x-patatt-0.8.0-dist \
  /nix/store/5i94qb1a9j3arw3x9psp61h3h8g8v8yi-patatt-0.8.0 \
  /nix/store/v9c8y28c5gfh5vnxh4b6ds3fsgmysqpx-b4-0.15.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vg3wh0v6yq2mlvm1xckvz1qaqvqbczki-patatt-0.8.0 \
  /nix/store/gqiwbpk0hn7096fch2y0g4j2jyhhn598-patatt-0.8.0-dist \
  /nix/store/1aqrwknc7ys2ykh7px4hqvjphhjdyvc8-b4-0.15.2-dist \
  /nix/store/vckslzhipqm2i7x9w17avld4whc0glan-b4-0.15.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zwpa6ac61y3qz4j4f7xvl6bhhn9l6i0l-patatt-0.8.0 \
  /nix/store/x6gwfxp6wqkq2rwpbyqk6lx4lcjcdl3a-b4-0.15.2-dist \
  /nix/store/0ymr02an4kfmmmbmpwz3d1f2wz9566am-patatt-0.8.0-dist \
  /nix/store/cmr622rxhv144sswvs0p9wj2ckrp1b7k-b4-0.15.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- patatt
- b4

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- patatt
- b4

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- b4
- patatt
