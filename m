From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qlever: init at 0.5.46
Date: Wed, 22 Apr 2026 09:08:53 +0000
Message-ID: <512128.c4294964624@nixpkgs.nixlore.dev>
In-Reply-To: <512128@nixpkgs.nixlore.dev>
References: <512128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512128#issuecomment-4294964624
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#512128](https://github.com/NixOS/nixpkgs/pull/512128)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512128`
Commit: [`4df80588e3c13b519982cc94c2928adfdec05630`](https://github.com/NixOS/nixpkgs/commit/4df80588e3c13b519982cc94c2928adfdec05630) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4df80588e3c13b519982cc94c2928adfdec05630..pull/512128/head))
Merge: [`2a82c75ba2c131e34f37b731d616c5f8ddaee240`](https://github.com/NixOS/nixpkgs/commit/2a82c75ba2c131e34f37b731d616c5f8ddaee240)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/24765197499

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512128-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://eljamm-untrusted.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  eljamm-untrusted.cachix.org-1:SwaioIF3bHK/3aboi29Xe7hAIVuJZsLEd5AGEXSqbLM=
  ' \
  /nix/store/v670g7i213y1chd6shv04vvlfpkkg4cd-python3.13-requests-sse-0.5.3 \
  /nix/store/1m4ds34ka8dlhv462057v2hwai6fvpgi-python3.13-requests-sse-0.5.3-dist \
  /nix/store/3zxvkzpr7zvpkxsn3ix5s3hicm29asi9-python3.14-requests-sse-0.5.3 \
  /nix/store/rpflxv9lh2ab1637280d253m36d20xvs-python3.14-requests-sse-0.5.3-dist \
  /nix/store/n889y9y3r13a77y20c1gcds2k9y5m2pr-qlever-control-0.5.46 \
  /nix/store/kl1irimpxa0rrfg658q237inxkwflar0-qlever-control-0.5.46-dist \
  /nix/store/z7bsvrqwqcjqs2mr7l35k827baagl6xf-qlever-0.5.46
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512128-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://eljamm-untrusted.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  eljamm-untrusted.cachix.org-1:SwaioIF3bHK/3aboi29Xe7hAIVuJZsLEd5AGEXSqbLM=
  ' \
  /nix/store/hll1rzqklbinpz4fbb5gr0nr9k2yya1k-python3.13-requests-sse-0.5.3 \
  /nix/store/hfdck7ncxdd4f17sk4scbjpcfifwz3gi-python3.13-requests-sse-0.5.3-dist \
  /nix/store/4xy7frj0mvjjl1gz9cdl2pi5bqfq4g8i-python3.14-requests-sse-0.5.3 \
  /nix/store/4lv01958yr7h4q1w2spaxm6pmyhr5ia4-python3.14-requests-sse-0.5.3-dist \
  /nix/store/y490kqj2r0hy7pvpzlpf3yjysg98pv11-qlever-0.5.46 \
  /nix/store/yd3q3k7nacn7752kr13mqa6p0wq8cbk3-qlever-control-0.5.46 \
  /nix/store/sj53016bfp0nr8yqzc8r5fjj6mm63nmg-qlever-control-0.5.46-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512128-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://eljamm-untrusted.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  eljamm-untrusted.cachix.org-1:SwaioIF3bHK/3aboi29Xe7hAIVuJZsLEd5AGEXSqbLM=
  ' \
  /nix/store/qcf18452bafh3sv0rjm54zgaz8yv3833-python3.13-requests-sse-0.5.3 \
  /nix/store/5xhq989qm16db70qkpmqwbmr0918y3bm-python3.13-requests-sse-0.5.3-dist \
  /nix/store/b5a5cb9lybbylsfnrn565wmzpa4vrxqy-python3.14-requests-sse-0.5.3 \
  /nix/store/8pknzmb2spxh923332bkp3asg7h6zlki-python3.14-requests-sse-0.5.3-dist \
  /nix/store/03r5r1vcl063ndp3npv033c41ckf45lq-qlever-control-0.5.46 \
  /nix/store/y2jzy8ka1wq3azlwi17q32dwgwqk5f5y-qlever-control-0.5.46-dist \
  /nix/store/brr2i05h20g64w3j4f2nsmiyd58l2959-qlever-0.5.46
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512128-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://eljamm-untrusted.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  eljamm-untrusted.cachix.org-1:SwaioIF3bHK/3aboi29Xe7hAIVuJZsLEd5AGEXSqbLM=
  ' \
  /nix/store/0a4ngm9v4q1kd6816ylmkl6gdj4s7w79-python3.13-requests-sse-0.5.3 \
  /nix/store/0nz9qj775rhrr5bwzijqd8q39z72ldnb-python3.13-requests-sse-0.5.3-dist \
  /nix/store/vzx7w7nkjn3a693z00v0hb7xbcifi8kl-python3.14-requests-sse-0.5.3 \
  /nix/store/mpimnqjkk162m8hqqp48aw29mg75b4db-python3.14-requests-sse-0.5.3-dist \
  /nix/store/l2whhjcifm5bq1cl7sxagf6pcdi62in8-qlever-0.5.46 \
  /nix/store/svns6b0ky9knwkb2z01hlikgysnann63-qlever-control-0.5.46 \
  /nix/store/kxdz6gybhp8z45m34q48mnqr8k2hdwq8-qlever-control-0.5.46-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.requests-sse
- python313Packages.requests-sse.dist
- python314Packages.requests-sse
- python314Packages.requests-sse.dist
- qlever
- qlever-control
- qlever-control.dist

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.requests-sse
- python313Packages.requests-sse.dist
- python314Packages.requests-sse
- python314Packages.requests-sse.dist
- qlever
- qlever-control
- qlever-control.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- python313Packages.requests-sse
- python313Packages.requests-sse.dist
- python314Packages.requests-sse
- python314Packages.requests-sse.dist
- qlever
- qlever-control
- qlever-control.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- python313Packages.requests-sse
- python313Packages.requests-sse.dist
- python314Packages.requests-sse
- python314Packages.requests-sse.dist
- qlever
- qlever-control
- qlever-control.dist
