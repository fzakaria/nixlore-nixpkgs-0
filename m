From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{gradio: 5.49.1 -> 6.1.0,gradio-client: 1.12.1 -> 2.0.1,gradio-pdf: 0.0.22 -> 0.0.23}
Date: Thu, 27 Nov 2025 05:33:18 +0000
Message-ID: <446537.c3584277240@nixpkgs.nixlore.dev>
In-Reply-To: <446537@nixpkgs.nixlore.dev>
References: <446537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446537#issuecomment-3584277240
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 446537`
Commit: [`7f111be1bb15bbb239da15f3106a86c258b6f643`](https://github.com/NixOS/nixpkgs/commit/7f111be1bb15bbb239da15f3106a86c258b6f643) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f111be1bb15bbb239da15f3106a86c258b6f643..pull/446537/head))
Merge: [`6e04d67d20371d41d3006bbff70bb0fb5f5de0d2`](https://github.com/NixOS/nixpkgs/commit/6e04d67d20371d41d3006bbff70bb0fb5f5de0d2)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19725704632

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-446537-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/536xj1szi42lc2c6cg9aflm2fb6ny0kg-python3.12-gradio-client-1.13.3 \
  /nix/store/xxbag0l236lga47iaxshq6n5291injri-python3.12-gradio-client-1.13.3-dist \
  /nix/store/sg41kzkcnhwqdy1phr99q18nlivbx10w-python3.12-gradio-pdf-0.0.22 \
  /nix/store/smnyqyjgppsykjk16iargknn6ql10pqs-python3.12-gradio-pdf-0.0.22-dist \
  /nix/store/6lbp8w2f308l7gfwrjyr3ldi3gvpyh1c-python3.12-gradio-5.49.1 \
  /nix/store/5412b5cs71335iz5n7m0w3432bxy75gy-python3.12-gradio-5.49.1-dist \
  /nix/store/m376liiaicmm4m2324605pcdk3j6nia7-python3.12-smolagents-1.21.3 \
  /nix/store/czs3s4wlbrdvbmnblhdhzpl35cg9abv7-python3.12-smolagents-1.21.3-dist \
  /nix/store/5a2lpv76wmb0k6li2whdhyla3szdmnp2-python3.12-txtai-9.1.0 \
  /nix/store/32jzvifsywrnhaw85sm1hrsqzvxlk8wp-python3.12-txtai-9.1.0-dist \
  /nix/store/vwm8hwdf4sss5vrcg1k48pj11jhi4hgz-python3.13-gradio-client-1.13.3 \
  /nix/store/qp31ymzkbyps7m7z338r7g2n9ywhk34j-python3.13-gradio-client-1.13.3-dist \
  /nix/store/16wan0y41104q86id1c6l2v81pg93hgx-python3.13-gradio-pdf-0.0.22 \
  /nix/store/djxr77z2bhqfx30lz67rh0rg4h47d5h1-python3.13-gradio-pdf-0.0.22-dist \
  /nix/store/c4gzhbskmhs9hvf0rchh1fji6n8wn8vs-python3.13-gradio-5.49.1 \
  /nix/store/rkzm5xwyzncd5wkq17is9dl3f86drfna-python3.13-gradio-5.49.1-dist \
  /nix/store/68f91jhwr4g6z7m0qr7sk0i4vhyj5fi2-python3.13-smolagents-1.21.3 \
  /nix/store/97mvhd2za8nwxa3zcxq3lym98wm5raxa-python3.13-smolagents-1.21.3-dist \
  /nix/store/05s5r0nm9928vppji8lp68vr8iniamdk-python3.13-txtai-9.1.0 \
  /nix/store/lr6fy168lbm427ykfpf3iq51yy9yb88x-python3.13-txtai-9.1.0-dist \
  /nix/store/zcqh2whjcgkdni8fdhvs7jzi5kdf3y25-python3.13-rembg-2.0.67 \
  /nix/store/arqnqb421v6zvq74h2m8fcp2hvizqwdq-python3.13-rembg-2.0.67-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-446537-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ws200zf97vvz1zz2w3mqwzr8j64wkk0z-python3.12-gradio-5.49.1 \
  /nix/store/9bvmpjlrzwyiwd6f8z9zk787blp82amh-python3.12-gradio-client-1.13.3 \
  /nix/store/j6v569d0a1q0bq6wy6pma52k6gz5n5h3-python3.12-gradio-client-1.13.3-dist \
  /nix/store/i9wk1d1h307cfja6l28fg6f0m1bh4zr4-python3.12-gradio-pdf-0.0.22 \
  /nix/store/rd883b0nvjjp5yfn18g5c4ck2bgjqy0y-python3.12-gradio-pdf-0.0.22-dist \
  /nix/store/q45x0m63084hdpvykb2paqpikrjvd9pm-python3.12-gradio-5.49.1-dist \
  /nix/store/sknz5qijd76glbqbx5829cn1h4af0dfh-python3.12-smolagents-1.21.3 \
  /nix/store/s5vsgc7s3l7f9w2n2jw3cfb08dxf7bng-python3.12-smolagents-1.21.3-dist \
  /nix/store/svcs6pymmnmmfj7p5r3fasqgxpqnzicz-python3.12-txtai-9.1.0 \
  /nix/store/0ppvk3kh313l24083qzg847bi0z17wj8-python3.12-txtai-9.1.0-dist \
  /nix/store/ib3c1lwrdfv2mlijxnzn021f9d75n5yl-python3.13-gradio-5.49.1 \
  /nix/store/8r6sxc818hrfmxn95qvfl8j4kywbqq8y-python3.13-gradio-client-1.13.3 \
  /nix/store/9ykkaaiphk5s98ahd2c7l8zxi57dvpd4-python3.13-gradio-client-1.13.3-dist \
  /nix/store/2zvixb6wagmiz6db429j2q24vrm3hfvl-python3.13-gradio-pdf-0.0.22 \
  /nix/store/1c59ijqgv154jaayczjxh69i9bs2938p-python3.13-gradio-pdf-0.0.22-dist \
  /nix/store/q4xf5907g25yjqy19hlbmcb4dkqpj8j8-python3.13-gradio-5.49.1-dist \
  /nix/store/rhynrfaacb4m93dc94hv2748adrpialn-python3.13-smolagents-1.21.3 \
  /nix/store/b861a433p8zjvlilmybh1jrgw9c0lnyy-python3.13-smolagents-1.21.3-dist \
  /nix/store/cnwg4lvq8imm1lryrrz54gisvp4wik3w-python3.13-txtai-9.1.0 \
  /nix/store/gpswsfhclvv227fc467p3mqxd3dvj5gh-python3.13-txtai-9.1.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 22 packages built:

- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- rembg
- rembg.dist

---
### `aarch64-linux`

  :white_check_mark: 20 packages built:

- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
