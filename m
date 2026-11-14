From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytango: 10.3.1 -> 10.3.2
Date: Sat, 14 Nov 2026 07:40:37 +0000
Message-ID: <587886.c6873968201@nixpkgs.nixlore.dev>
In-Reply-To: <587886@nixpkgs.nixlore.dev>
References: <587886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587886#issuecomment-6873968201
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587886`
Commit: [`86678a25ab1985de37994a630841357674935d51`](https://github.com/NixOS/nixpkgs/commit/86678a25ab1985de37994a630841357674935d51) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/86678a25ab1985de37994a630841357674935d51..pull/587886/head))
Merge: [`969773b1d28de953f5f448ab9ad19c0cfbf7942e`](https://github.com/NixOS/nixpkgs/commit/969773b1d28de953f5f448ab9ad19c0cfbf7942e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43571233695/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/13652lckcyzz6qnl913ccdcdk7wbllng-python3.14-quango-3.4.2-dist \
  /nix/store/3hl93rxqxm5c8bk3cxsbgz6h9gr5bmya-python3.13-pluto-3.4.6-dist \
  /nix/store/6435cvpa1gbniq2xg21f2ii9pf9gqhmm-python3.14-quango-3.4.2 \
  /nix/store/qinllisbyjslyapf1y4cvkhysmwbrp45-python3.13-pluto-3.4.6 \
  /nix/store/kh4ha9z7gvrjaqnmn6bp30rfw63q5bpa-python3.13-pytango-10.3.2-dist \
  /nix/store/ilvlmajv29108dg82fqq1zbm8xplq2ml-python3.13-quango-3.4.2 \
  /nix/store/dc1x5ql975a1smjj54h7ppaii4bm5rfn-python3.14-pytango-10.3.2 \
  /nix/store/037gls511ykdxzxs8m0zhq25h8ykxbgz-python3.14-pluto-3.4.6 \
  /nix/store/sdv9039g11fgp89v0j3zqc5cp476ls7z-python3.14-pluto-3.4.6-dist \
  /nix/store/3mrwvl8fjaw3az1r2x42v240myksc99y-python3.13-quango-3.4.2-dist \
  /nix/store/ys9lplxzpv5v5pigrkjmf2f7p90qxv8y-python3.14-pytango-10.3.2-dist \
  /nix/store/k0h2wla8l31zz3fj6z80xzhnsjfbdp46-python3.13-pytango-10.3.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ll28w528hz2fwd85b679dfj2dg2fwg6s-python3.13-pluto-3.4.6-dist \
  /nix/store/arab2kl1slknn9acmi4735w42nxsv9nq-python3.14-quango-3.4.2-dist \
  /nix/store/nz3m8wz9zrwsbwprx73svva3h2ha2crq-python3.13-quango-3.4.2-dist \
  /nix/store/jwnc2zh560k6h6sb1r8ymp5fawi52h1g-python3.13-pluto-3.4.6 \
  /nix/store/5ja6r249ihw1657rv821p8v546m9vsvl-python3.13-quango-3.4.2 \
  /nix/store/yzkxx15xvdyz1b1ngrm53kpym3l3vfhl-python3.14-pluto-3.4.6 \
  /nix/store/yl6qlf5xv3vrnp6qbipihl8frlfyrxsk-python3.13-pytango-10.3.2 \
  /nix/store/f1c40p4jpi4yvydbcwmr2v0sjzc5v4b4-python3.14-pytango-10.3.2 \
  /nix/store/8dlh0925bspmfswqyyxg97s6a9d4gp2c-python3.14-pluto-3.4.6-dist \
  /nix/store/5m6mmdvyc5q95ssdbya9kw0aqqyvm3vh-python3.14-quango-3.4.2 \
  /nix/store/4bfk7svmjk6gij5ngkxdr4n0v401ivnq-python3.13-pytango-10.3.2-dist \
  /nix/store/3aispdbifcdkp1fb7a1yl9mqzmz6a4ss-python3.14-pytango-10.3.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.pytango
- python313Packages.pluto
- python313Packages.quango
- python314Packages.pytango
- python314Packages.pluto
- python314Packages.quango

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.pytango
- python313Packages.pluto
- python314Packages.pluto
- python314Packages.quango
- python314Packages.pytango
- python313Packages.quango
