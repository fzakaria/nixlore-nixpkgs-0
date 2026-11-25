From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] numkong: fix build on aarch64-linux
Date: Wed, 25 Nov 2026 16:49:16 +0000
Message-ID: <593137.c7168581688@nixpkgs.nixlore.dev>
In-Reply-To: <593137@nixpkgs.nixlore.dev>
References: <593137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593137#issuecomment-7168581688
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 593137 -p numkong`
Commit: [`aeefe7a22d4f66667f090cb9f3f9c87014806efe`](https://github.com/NixOS/nixpkgs/commit/aeefe7a22d4f66667f090cb9f3f9c87014806efe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aeefe7a22d4f66667f090cb9f3f9c87014806efe..pull/593137/head))
Merge: [`95fc0b1452ad26e2f6dee0f858d541ccd2c63b7c`](https://github.com/NixOS/nixpkgs/commit/95fc0b1452ad26e2f6dee0f858d541ccd2c63b7c)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/45657563881/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/hz27nsdwsldp9l3pw7a87j96n66gdw5v-numkong-7.8.7 \
  /nix/store/mq5gc1l8nx4pzf9vq4rd1djmgniwqksj-numkong-7.8.7-lib \
  /nix/store/inw91z6hvgbr0b1v590xy4xyk7nc2cvv-numkong-7.8.7-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/y1pww47ms81bidlpcqmw47zjg3r8dcmi-numkong-7.8.7 \
  /nix/store/dxw43vnghq5y9pj1cqb9j3h5agxzcim8-numkong-7.8.7-dev \
  /nix/store/md3r45s93r9q7w4x63rs5r9khjha37p5-numkong-7.8.7-lib
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- numkong

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- numkong
