From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.weblate-language-data: 2026.8 -> 2026.10
Date: Fri, 23 Oct 2026 13:58:21 +0000
Message-ID: <549530.c6366605459@nixpkgs.nixlore.dev>
In-Reply-To: <549530@nixpkgs.nixlore.dev>
References: <549530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549530#issuecomment-6366605459
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 549530`
Commit: [`767a3d3e16bf03af48f9054030831c26526aa0f0`](https://github.com/NixOS/nixpkgs/commit/767a3d3e16bf03af48f9054030831c26526aa0f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/767a3d3e16bf03af48f9054030831c26526aa0f0..pull/549530/head))
Merge: [`e9a6453ac2bdad4154e64a60714b3217c33d3932`](https://github.com/NixOS/nixpkgs/commit/e9a6453ac2bdad4154e64a60714b3217c33d3932)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39961497785/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0ci3wqzcx77a7b317bk4i7959hg74nw7-python3.14-translation-finder-3.4.0-dist \
  /nix/store/dnxb59k02wk95ylcc0h2hc48wggq4gy3-python3.14-weblate-language-data-2026.10-dist \
  /nix/store/7lxzqwqmfjbi47z59hrz8n5lywbjv58n-weblate-2026.9.1 \
  /nix/store/4wcigsar982qdc4ypvb24vqnanpcnm5g-python3.14-weblate-language-data-2026.10 \
  /nix/store/6h2779zyc3dvjvkg2n23adgic26wymsp-python3.13-weblate-language-data-2026.10 \
  /nix/store/9as1rvya1l06rgc1krn7ny1dic0aj1pq-python3.13-weblate-language-data-2026.10-dist \
  /nix/store/yjrnjl594phz4yjyys27w0ssil2svfxb-python3.14-translation-finder-3.4.0 \
  /nix/store/cmjrrksz5d9fd91i2rqmk84p3f2pg5b9-python3.13-translation-finder-3.4.0 \
  /nix/store/fm80863a8l0iv88lr5j0b53kg5h33j6g-weblate-2026.9.1-static \
  /nix/store/2j3gn4c1534snn27kqsiqc3yi7slksq5-python3.13-translation-finder-3.4.0-dist \
  /nix/store/lh0wrl34bdwbw33gyqgbqvjvgp04rllf-weblate-2026.9.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1akzqizd0mrvqrndx88a9j36gnx04124-python3.13-translation-finder-3.4.0 \
  /nix/store/388485y8frw1np9yw3skw5jh6ghcwi71-python3.13-weblate-language-data-2026.10 \
  /nix/store/kipfzpqlj8bmcsh0z9ma71qffykvdd19-python3.14-weblate-language-data-2026.10 \
  /nix/store/pgjnp10c7r3gi96i4xgp7k0iv595gpj6-weblate-2026.9.1-static \
  /nix/store/wcm7byqpa8kqkv19vyrxf6x0857nkaii-python3.14-weblate-language-data-2026.10-dist \
  /nix/store/idlmx3dv1zq9syxx10wbypk82n3nw7fg-python3.13-weblate-language-data-2026.10-dist \
  /nix/store/9bpi38yds56nw09i1mc51ha1nn0kcil5-weblate-2026.9.1 \
  /nix/store/p17fglc6s7ih4585a066h5rhd744qx8r-python3.13-translation-finder-3.4.0-dist \
  /nix/store/qr5ms8jjczpmn0mqlhkr63f23k1r5riv-python3.14-translation-finder-3.4.0-dist \
  /nix/store/021n4jd2s11zcgk7jf10vvyhw7s4j3lg-weblate-2026.9.1-dist \
  /nix/store/zvjd2kpwny4rvv03y2zcmkj0xhrwz5rg-python3.14-translation-finder-3.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pyhaqhvmd41y9547cy9k47maws9s1m8i-python3.14-weblate-language-data-2026.10 \
  /nix/store/crxsyal02lbh730pj5rqfw66pxad6kga-python3.13-translation-finder-3.4.0-dist \
  /nix/store/kmwjkr1md8kql7g3q8dq34z9vraia7zh-python3.13-weblate-language-data-2026.10 \
  /nix/store/gqrh69r3rjamqg433gqn3g941pbl3j5s-python3.13-weblate-language-data-2026.10-dist \
  /nix/store/7g1cvc5km41x551g2kw7ik9qfhqlz168-python3.14-translation-finder-3.4.0-dist \
  /nix/store/p23b0zh5rzcxfkkr6c504zij68mppm6j-python3.14-weblate-language-data-2026.10-dist \
  /nix/store/l97rq3984wbjfpih46riknzbfpdwd2d7-python3.14-translation-finder-3.4.0 \
  /nix/store/f33y0kxxbq3lwnb2hx0zj5hrpl60qx82-python3.13-translation-finder-3.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.weblate-language-data
- python313Packages.translation-finder
- python314Packages.translation-finder
- python314Packages.weblate-language-data
- weblate

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python314Packages.translation-finder
- python314Packages.weblate-language-data
- python313Packages.translation-finder
- python313Packages.weblate-language-data
- weblate

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.translation-finder
- python313Packages.weblate-language-data
- python314Packages.translation-finder
- python314Packages.weblate-language-data
