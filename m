From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] obfs4: 0.7.0 -> 0.8.0
Date: Tue, 09 Dec 2025 18:42:43 +0000
Message-ID: <469369.c3633729006@nixpkgs.nixlore.dev>
In-Reply-To: <469369@nixpkgs.nixlore.dev>
References: <469369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469369#issuecomment-3633729006
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469369`
Commit: [`c4fc9f0e419a82ad16dc363fd19a08865cdb13ea`](https://github.com/NixOS/nixpkgs/commit/c4fc9f0e419a82ad16dc363fd19a08865cdb13ea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c4fc9f0e419a82ad16dc363fd19a08865cdb13ea..pull/469369/head))
Merge: [`95ec405523601dd0a9acbd0467c308475c25fdf6`](https://github.com/NixOS/nixpkgs/commit/95ec405523601dd0a9acbd0467c308475c25fdf6)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20074416292

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469369-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mimgg4cv23wnalhlzjhx5kna80k066xl-carburetor-5.1.1 \
  /nix/store/b2k1gxhbqik3j1czvdjjv3yaknhqv468-ivpn-service-3.14.34 \
  /nix/store/ncc0idaqg05i9rbbn6rm8j20563g3vip-ivpn-ui-3.14.34 \
  /nix/store/3dsxxq0qacc68kskmg44z702jl76zzvl-obfs4-0.8.0 \
  /nix/store/9rw0miy9pykcrvy8w1xl5c1kcbc0vihj-onionshare-2.6.3 \
  /nix/store/bgpr3nqb21b8dp26p5739cd141ccrd5i-onionshare-2.6.3-dist \
  /nix/store/ick4w0zh4ifh81b3gyqszgc8hr4gd2l9-onionshare-cli-2.6.3 \
  /nix/store/ai78cbgz7mjlh9gqjdd9hm2lgb8y4av6-onionshare-cli-2.6.3-dist \
  /nix/store/fqzxb3a38jxl1icmbpbzfr372hrm75p5-tractor-5.1.0 \
  /nix/store/wicglgphwa4cg7zv799hpd755jc0mqc4-tractor-5.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469369-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/984smz46iqgmb4ybclaim193zbvwj289-carburetor-5.1.1 \
  /nix/store/fq2dfbpfhm5nmsshl2saw36gf18z8flh-ivpn-service-3.14.34 \
  /nix/store/1xgimr4cjqp55s76b0cq5y1wf5i5s82j-obfs4-0.8.0 \
  /nix/store/3kmr4d2ykvyj84jxbid09lmx4gvh8nzr-onionshare-cli-2.6.3 \
  /nix/store/dqyn3fgc99m250814x8qbjww9acik0sd-onionshare-2.6.3 \
  /nix/store/zwrk63ckp50mzq7pzmspm43gry7w8nlf-onionshare-2.6.3-dist \
  /nix/store/z0vp73dmbfsppdjdqgflvdbsr7kdkji5-onionshare-cli-2.6.3-dist \
  /nix/store/3b6wpv9wn750q9fkk1l5zl3bmzj7n83y-tractor-5.1.0 \
  /nix/store/sckiap7p7d4kdsn86ndmsllcqs9xch0b-tractor-5.1.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469369-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fjcfmqkhqjv3idakmxxxw85qn3xjclzn-obfs4-0.8.0 \
  /nix/store/rn0qy5wn3dc9gcqfy1ysfwrdrak93dny-onionshare-cli-2.6.3 \
  /nix/store/n4v1jd7z7ilf3354aj5qbpbjz9za49zy-onionshare-cli-2.6.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469369-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/l9l8xhpp7ajrk3bsz9krjki8vvqs9hr5-obfs4-0.8.0 \
  /nix/store/lg8n4n0pc9qjl18jiwdm3wrhla1czyzd-onionshare-cli-2.6.3 \
  /nix/store/3v2gzasnms2crh2gmp0n6xffhddj9w4j-onionshare-cli-2.6.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- carburetor
- ivpn-service
- ivpn-ui
- obfs4
- onionshare
- onionshare-gui
- onionshare-gui.dist
- onionshare.dist
- tractor
- tractor.dist

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- carburetor
- ivpn-service
- obfs4
- onionshare
- onionshare-gui
- onionshare-gui.dist
- onionshare.dist
- tractor
- tractor.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- obfs4
- onionshare
- onionshare.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- obfs4
- onionshare
- onionshare.dist
