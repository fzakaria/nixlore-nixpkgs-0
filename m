From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.readabilipy: regenerate lockfile
Date: Sat, 22 Nov 2025 03:38:10 +0000
Message-ID: <463916.c3565489634@nixpkgs.nixlore.dev>
In-Reply-To: <463916@nixpkgs.nixlore.dev>
References: <463916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463916#issuecomment-3565489634
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463916`
Commit: [`7455daec311f5a321cd0420ad6cfcb59be6ab4a1`](https://github.com/NixOS/nixpkgs/commit/7455daec311f5a321cd0420ad6cfcb59be6ab4a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7455daec311f5a321cd0420ad6cfcb59be6ab4a1..pull/463916/head))
Merge: [`9eb6d576fd30523db450e7ab3ac78f1a70c88260`](https://github.com/NixOS/nixpkgs/commit/9eb6d576fd30523db450e7ab3ac78f1a70c88260)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19589579614

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463916-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hfghq4ma5q4pxcylm20xb6j3vvgfx8ld-python3.13-iocsearcher-2.4.8 \
  /nix/store/cxhyc01fdqmqagw6s6zfb98kf6d6q8ws-python3.13-iocsearcher-2.4.8-dist \
  /nix/store/32i5nlqwy76jiiwgyzzqm8fdba99p68k-python3.12-iocsearcher-2.4.8 \
  /nix/store/fvmahzqv9y8sc6aw1i7mkgaijmlvwbw2-python3.12-iocsearcher-2.4.8-dist \
  /nix/store/cplla9azymhmszhi694mw33iy557i93z-python3.12-readabilipy-0.3.0 \
  /nix/store/2v6hnmnb6s1yglw0spz6dvx1nmb55l2w-python3.12-readabilipy-0.3.0-dist \
  /nix/store/9j63365gdddi7myk3lbi361zhh4gc48n-python3.13-readabilipy-0.3.0 \
  /nix/store/q4yg5qvmr1wq85hbav4hrcd4mljkh1sc-python3.13-readabilipy-0.3.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463916-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6faawhhxfk4z0kpd3lq38qxlz8mykqf8-python3.13-iocsearcher-2.4.8 \
  /nix/store/0b6plzjklq029h2kz1lf50pvj7zhgjcg-python3.13-iocsearcher-2.4.8-dist \
  /nix/store/myzkxyh70lkz6zvmfzvsbjbjyh8n47a5-python3.12-iocsearcher-2.4.8 \
  /nix/store/advia50sarlv08jrrhdvz5vi4x0snz66-python3.12-iocsearcher-2.4.8-dist \
  /nix/store/n2l2mizymb68l64mnamvgys0wba3dn1l-python3.12-readabilipy-0.3.0 \
  /nix/store/kqjwdfg0qk9flgcaj00bwdahfcsilv1h-python3.12-readabilipy-0.3.0-dist \
  /nix/store/2dcy57aa06abn1vqy2r4x39wwf2f329d-python3.13-readabilipy-0.3.0 \
  /nix/store/zwbik3c100grni1q6xzk4dc3zfr20dxp-python3.13-readabilipy-0.3.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463916-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fjkib4vh7p29n50vh0w94z3vncvw867y-python3.13-iocsearcher-2.4.8 \
  /nix/store/gnssrynyds6c82vk9mm64glyx0271lbi-python3.13-iocsearcher-2.4.8-dist \
  /nix/store/j9yr50m9z7zbvr8sx578341nb49cg58h-python3.12-iocsearcher-2.4.8 \
  /nix/store/k844xgavvhlppbq4q0qnhc4qbyg6vl98-python3.12-iocsearcher-2.4.8-dist \
  /nix/store/c9x6pbcjq60i96kb47cay8mp5lpnz4x6-python3.12-readabilipy-0.3.0 \
  /nix/store/3sxynaf32l5c6fjkcf8kl679wrmbf7fx-python3.12-readabilipy-0.3.0-dist \
  /nix/store/rqd1jm57i30dkwhxw8pg8qhwjqk5kld7-python3.13-readabilipy-0.3.0 \
  /nix/store/9p0zpf1asizfi540zv27mrh3f1y42aag-python3.13-readabilipy-0.3.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463916-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2vpg93khs0siazlblpmxgam7hgvycbf2-python3.13-iocsearcher-2.4.8 \
  /nix/store/byvb05nrwy72q714jxyyvzzgk45hkps7-python3.13-iocsearcher-2.4.8-dist \
  /nix/store/893q49znx4bqcc867g8a8wx427v77yya-python3.12-iocsearcher-2.4.8 \
  /nix/store/5h9qdbjqfl509rj4z32p4ajmyncmx5k6-python3.12-iocsearcher-2.4.8-dist \
  /nix/store/zv63y5yhypxzrccx0giz817jc4mld39v-python3.12-readabilipy-0.3.0 \
  /nix/store/qlk2hyr6k9wm41dvj2vdiswz9gn5ah03-python3.12-readabilipy-0.3.0-dist \
  /nix/store/n5zz2fs6q3bby9565fqa6q1s5ic3sf5v-python3.13-readabilipy-0.3.0 \
  /nix/store/cpi50ms15h0hm0gbqypl2kpfg1zqw1z9-python3.13-readabilipy-0.3.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- iocsearcher (python313Packages.iocsearcher)
- iocsearcher.dist (python313Packages.iocsearcher.dist)
- python312Packages.iocsearcher
- python312Packages.iocsearcher.dist
- python312Packages.readabilipy
- python312Packages.readabilipy.dist
- python313Packages.readabilipy
- python313Packages.readabilipy.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- iocsearcher (python313Packages.iocsearcher)
- iocsearcher.dist (python313Packages.iocsearcher.dist)
- python312Packages.iocsearcher
- python312Packages.iocsearcher.dist
- python312Packages.readabilipy
- python312Packages.readabilipy.dist
- python313Packages.readabilipy
- python313Packages.readabilipy.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- iocsearcher (python313Packages.iocsearcher)
- iocsearcher.dist (python313Packages.iocsearcher.dist)
- python312Packages.iocsearcher
- python312Packages.iocsearcher.dist
- python312Packages.readabilipy
- python312Packages.readabilipy.dist
- python313Packages.readabilipy
- python313Packages.readabilipy.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- iocsearcher (python313Packages.iocsearcher)
- iocsearcher.dist (python313Packages.iocsearcher.dist)
- python312Packages.iocsearcher
- python312Packages.iocsearcher.dist
- python312Packages.readabilipy
- python312Packages.readabilipy.dist
- python313Packages.readabilipy
- python313Packages.readabilipy.dist
