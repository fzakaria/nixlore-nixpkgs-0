From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mathics3: init at 10.0.1, python3Packages.mathics3-scanner: init at 10.0.1, python3Packages.timed-threads: init at 2.0.0
Date: Tue, 20 Oct 2026 07:54:24 +0000
Message-ID: <460470.c6286193964@nixpkgs.nixlore.dev>
In-Reply-To: <460470@nixpkgs.nixlore.dev>
References: <460470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460470#issuecomment-6286193964
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 460470`
Commit: [`dc71b25afc6ba8d9d5d0f4ed57656b9d1f53f922`](https://github.com/NixOS/nixpkgs/commit/dc71b25afc6ba8d9d5d0f4ed57656b9d1f53f922) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc71b25afc6ba8d9d5d0f4ed57656b9d1f53f922..pull/460470/head))
Merge: [`0370aa90297f19346ff382bea771131b156c2ea4`](https://github.com/NixOS/nixpkgs/commit/0370aa90297f19346ff382bea771131b156c2ea4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39385726455/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p2ly00qv6kp5n5b1h4cqnnymmi3ag1sn-python3.13-mathics3-scanner-10.0.1-dist \
  /nix/store/jdyj83h70l82r1xr8p9vfr6wpvhgchb4-python3.14-timed-threads-2.0.0-dist \
  /nix/store/rk1i9rqx5r947v212qimkfx4ll5szzbq-python3.14-mathics3-scanner-10.0.1 \
  /nix/store/4nhrwbl460s4g8f9vyinjgrvbc8h65lm-python3.14-timed-threads-2.0.0 \
  /nix/store/9j5szrkba7p42dnfmgaqk87wnfy81snl-mathics3-10.0.1-dist \
  /nix/store/rlsf5f94h0fs6m35lgwz7aqvbd5bxa0k-python3.13-mathics3-scanner-10.0.1 \
  /nix/store/wpkzfrmjx0kqq7rxgvcc4ww51yja7xqj-python3.13-timed-threads-2.0.0-dist \
  /nix/store/v0657byix63npwgzsanxbdwq8sspb0xp-python3.13-timed-threads-2.0.0 \
  /nix/store/41imbm4405ki4vr8ndnhza21jif3v2sx-mathics3-10.0.1 \
  /nix/store/s1df64nbwcbslviapdlxmvf2qd2x73qi-python3.14-mathics3-scanner-10.0.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0vlh1w0m22xfd4427h7z9jq7lmpgl1av-python3.13-timed-threads-2.0.0 \
  /nix/store/s88a2gmdwql60j4p6n6kxvxhlwqx49da-python3.14-timed-threads-2.0.0 \
  /nix/store/hicyn906yniw6ih50gc26jprr9ppa3a7-mathics3-10.0.1-dist \
  /nix/store/hidrrs777ll91jlswghh09w2wbb1j8xr-python3.14-mathics3-scanner-10.0.1 \
  /nix/store/mam5lbwha5h8ghk5ki00w4ppmnl3yw18-python3.14-timed-threads-2.0.0-dist \
  /nix/store/xlsa89vl4irzdgkmxcsg0m64nyclws2z-mathics3-10.0.1 \
  /nix/store/l2v0jazgfi3ipwzhgkjdl68ff8xg6a9l-python3.13-mathics3-scanner-10.0.1 \
  /nix/store/k0908z93xafsjcgxvbmphj4vgzgf5cqf-python3.13-mathics3-scanner-10.0.1-dist \
  /nix/store/81zdbhrxx4krsgyh58waj6q85925k21b-python3.13-timed-threads-2.0.0-dist \
  /nix/store/9rpygpbgbz7zm4j42z2kn8114c7lqrn2-python3.14-mathics3-scanner-10.0.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b6kll43w6zh35803krxvvp8xcrzaqwig-mathics3-10.0.1-dist \
  /nix/store/sf7mpz95dc767plak0kfw0s4p486bqan-python3.14-mathics3-scanner-10.0.1 \
  /nix/store/5690n4l1f1kix9q5l6nrsafqjpck4xdw-python3.13-timed-threads-2.0.0 \
  /nix/store/l98y91ndrnpncxx93mh87qgczanlfbri-python3.14-timed-threads-2.0.0 \
  /nix/store/p54jg37g9hh1zifcvfm1n2brnrdm9zjg-python3.13-mathics3-scanner-10.0.1 \
  /nix/store/73yp65ada1zn8m35rim82vzy3wzrsmlj-python3.13-timed-threads-2.0.0-dist \
  /nix/store/vkvn0rgxzyqzwcdikiff13m111nmc5xs-python3.14-timed-threads-2.0.0-dist \
  /nix/store/b4sancd6cdfqi48r8fwczgdqvs0xfp20-python3.14-mathics3-scanner-10.0.1-dist \
  /nix/store/4xg0yaan4jf57yxmskf60pkn16yi8zd7-mathics3-10.0.1 \
  /nix/store/nnjlb0c9lbnxn3665rxdgvlxm31rmmm9-python3.13-mathics3-scanner-10.0.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.timed-threads
- python313Packages.mathics3-scanner
- python314Packages.timed-threads
- python314Packages.mathics3-scanner
- mathics3

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.timed-threads
- python314Packages.mathics3-scanner
- python314Packages.timed-threads
- python313Packages.mathics3-scanner
- mathics3

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- mathics3
- python313Packages.mathics3-scanner
- python313Packages.timed-threads
- python314Packages.mathics3-scanner
- python314Packages.timed-threads
