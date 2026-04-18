From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bce-python-sdk: 0.9.59 -> 0.9.63
Date: Sat, 18 Apr 2026 15:49:10 +0000
Message-ID: <478763.c4274036400@nixpkgs.nixlore.dev>
In-Reply-To: <478763@nixpkgs.nixlore.dev>
References: <478763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478763#issuecomment-4274036400
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 478763`
Commit: [`74aa977dce57c49cf0b954c43bb47d08f3258eae`](https://github.com/NixOS/nixpkgs/commit/74aa977dce57c49cf0b954c43bb47d08f3258eae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/74aa977dce57c49cf0b954c43bb47d08f3258eae..pull/478763/head))
Merge: [`5123d9447e4a5af1509a7e28170b1b8cd6ce6269`](https://github.com/NixOS/nixpkgs/commit/5123d9447e4a5af1509a7e28170b1b8cd6ce6269)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24607751643

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-478763-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/10qadx6qzsa5pr6svmj46ml4rld15qqm-python3.13-aistudio-sdk-0.3.8 \
  /nix/store/jgwxdcaf714ixvfkpw2fp4hw68h2d68c-python3.13-aistudio-sdk-0.3.8-dist \
  /nix/store/d6rg2vrixm6zsbxc87hzbf8lwxk8fp1b-python3.13-bce-python-sdk-0.9.63 \
  /nix/store/5anvfzv4bxjfxjzgm6wgwl2snf0h2w70-python3.13-bce-python-sdk-0.9.63-dist \
  /nix/store/hd3w6azijfd83mx39zdrx5fxw5bbmbg5-python3.13-paddleocr-3.4.0 \
  /nix/store/wx235awabpqr8mm7y19swza47hjwvr29-python3.13-paddleocr-3.4.0-dist \
  /nix/store/ii28q2i0dq69dzbqdibahhyhziwcarjy-python3.13-paddlex-3.4.3 \
  /nix/store/majyb3sgia734rjrdid2hzjn5q3jkmmz-python3.13-paddlex-3.4.3-dist \
  /nix/store/59bmxsbaca5490khjg3gpld8hdbmxhbi-python3.14-aistudio-sdk-0.3.8 \
  /nix/store/3llkp1xbf6bidbwsx7r8xgrph99iccjy-python3.14-aistudio-sdk-0.3.8-dist \
  /nix/store/x6181rzh9ffapjryqllgk3a2hx5sr8lc-python3.14-bce-python-sdk-0.9.63 \
  /nix/store/qhm1mpwh5as1fx3pz3kcan9p6zlc2738-python3.14-bce-python-sdk-0.9.63-dist \
  /nix/store/sfdh0xwjfapkacc83xacw93r3whng5gi-python3.14-paddlex-3.4.3 \
  /nix/store/0091knaq9dj4x1ly8krxrm51v8pna55x-python3.14-paddlex-3.4.3-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-478763-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zp1p9fm4nnn4lg9jcqqp5sqnnxhq67zi-python3.13-aistudio-sdk-0.3.8 \
  /nix/store/bscvf1jn1c3gwa3mm9p8rids47r35h8g-python3.13-aistudio-sdk-0.3.8-dist \
  /nix/store/qqpwc8zzkmfl02qram4qn1xx8mwfylmy-python3.13-bce-python-sdk-0.9.63 \
  /nix/store/lf2yddjjjkl33gs13wyprfindfq3p5a1-python3.13-bce-python-sdk-0.9.63-dist \
  /nix/store/4ci8lkrn8zrkpp3pdv1pn8c5gxwmbfxq-python3.13-paddlex-3.4.3 \
  /nix/store/q8k4b0gr2z26r3wh01d8d6xsbfd6r5ym-python3.13-paddlex-3.4.3-dist \
  /nix/store/qm5dalfgkb7ismn4fap2vw2b14vs41mr-python3.14-aistudio-sdk-0.3.8 \
  /nix/store/yis17x22id3541c6hbvgzq0l92a5pafk-python3.14-aistudio-sdk-0.3.8-dist \
  /nix/store/49f9y6a401z1v7rwcjvhg2vmvfhn062s-python3.14-bce-python-sdk-0.9.63 \
  /nix/store/f0ch7l48h0464pip0pzjwm1yq7mc8l6s-python3.14-bce-python-sdk-0.9.63-dist \
  /nix/store/m0k4wqf891kdvjn39k15li1q3vvl1zcp-python3.14-paddlex-3.4.3 \
  /nix/store/8b91jqjq85qb4xv9x3rq4g282mirxay7-python3.14-paddlex-3.4.3-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-478763-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/i83kpy779ia86kffs38aacyxky2z7kgg-python3.13-aistudio-sdk-0.3.8 \
  /nix/store/ng4fl85hmwma2h60sb70x9b3v6q474r3-python3.13-aistudio-sdk-0.3.8-dist \
  /nix/store/g1arf7jvvr4x4ls32c0gkxg38gf9c5pm-python3.13-bce-python-sdk-0.9.63 \
  /nix/store/fxvkgh3jbwz81r0hdfq1kr5mpis6r9ix-python3.13-bce-python-sdk-0.9.63-dist \
  /nix/store/6zbsf3928qqvig6yn74q99slx44dkshh-python3.13-paddlex-3.4.3 \
  /nix/store/x12s623qxfhcgzsl0ir4imbrrcla6gpz-python3.13-paddlex-3.4.3-dist \
  /nix/store/6v741kad0jcg299y7s1bars2ymzgjb62-python3.14-aistudio-sdk-0.3.8 \
  /nix/store/1775nydw2sw0d1qql49p0vil70cgkybn-python3.14-aistudio-sdk-0.3.8-dist \
  /nix/store/2vi9flraszcrm8hj6vr3p97lf3wyfp0r-python3.14-bce-python-sdk-0.9.63 \
  /nix/store/m5rqyrhpj2lrjva4hll28xzi9cggg263-python3.14-bce-python-sdk-0.9.63-dist \
  /nix/store/nlxn5562ijc1v7j6m9y9ahlqliaxkr8z-python3.14-paddlex-3.4.3 \
  /nix/store/9m5bvc3896sab2cplj04igfa10hps0al-python3.14-paddlex-3.4.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-478763-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rd4gzs4zpj79vkqx7xvzrm4bjhdxs8cs-python3.13-aistudio-sdk-0.3.8 \
  /nix/store/5dym5c6frp46x533j2kr86m6zjmfl5y7-python3.13-aistudio-sdk-0.3.8-dist \
  /nix/store/3pqpl0855hcsnhydky4rglnpmq467n4v-python3.13-bce-python-sdk-0.9.63 \
  /nix/store/6rxfih3pbj0z8h9rsndjxjhnd3xlivdz-python3.13-bce-python-sdk-0.9.63-dist \
  /nix/store/711y4v16jggmnhbi3aflym99mbc12wkr-python3.13-paddleocr-3.4.0 \
  /nix/store/2mr6j68cfm1ls1qfn6cfph704ghg2ykk-python3.13-paddleocr-3.4.0-dist \
  /nix/store/kscd60ragmg5ziqsh3igd1n4lxr91gwk-python3.13-paddlex-3.4.3 \
  /nix/store/kfq0g5k5qf3y0p2kaa9jabldjdbb6pw1-python3.13-paddlex-3.4.3-dist \
  /nix/store/qy6aqznjw2z907s6ahsjihlq76v40h99-python3.14-aistudio-sdk-0.3.8 \
  /nix/store/68cx3amrg3rrc1yi14g8d7d7iyrmbhvs-python3.14-aistudio-sdk-0.3.8-dist \
  /nix/store/igh6h2lqiar1m3yv18zrvcm8v77a96m2-python3.14-bce-python-sdk-0.9.63 \
  /nix/store/fzw28g54xi03ynp270h8vs9dx6afy6l8-python3.14-bce-python-sdk-0.9.63-dist \
  /nix/store/fgm0b9n011wvs80rx2vfn12yvn6khpmg-python3.14-paddlex-3.4.3 \
  /nix/store/4g5i8ik77334ignxh1cw7a1s5p827i5r-python3.14-paddlex-3.4.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- python313Packages.aistudio-sdk
- python313Packages.aistudio-sdk.dist
- python313Packages.bce-python-sdk
- python313Packages.bce-python-sdk.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.paddlex
- python313Packages.paddlex.dist
- python314Packages.aistudio-sdk
- python314Packages.aistudio-sdk.dist
- python314Packages.bce-python-sdk
- python314Packages.bce-python-sdk.dist
- python314Packages.paddlex
- python314Packages.paddlex.dist

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- python313Packages.aistudio-sdk
- python313Packages.aistudio-sdk.dist
- python313Packages.bce-python-sdk
- python313Packages.bce-python-sdk.dist
- python313Packages.paddlex
- python313Packages.paddlex.dist
- python314Packages.aistudio-sdk
- python314Packages.aistudio-sdk.dist
- python314Packages.bce-python-sdk
- python314Packages.bce-python-sdk.dist
- python314Packages.paddlex
- python314Packages.paddlex.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 12 packages built:

- python313Packages.aistudio-sdk
- python313Packages.aistudio-sdk.dist
- python313Packages.bce-python-sdk
- python313Packages.bce-python-sdk.dist
- python313Packages.paddlex
- python313Packages.paddlex.dist
- python314Packages.aistudio-sdk
- python314Packages.aistudio-sdk.dist
- python314Packages.bce-python-sdk
- python314Packages.bce-python-sdk.dist
- python314Packages.paddlex
- python314Packages.paddlex.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 14 packages built:

- python313Packages.aistudio-sdk
- python313Packages.aistudio-sdk.dist
- python313Packages.bce-python-sdk
- python313Packages.bce-python-sdk.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.paddlex
- python313Packages.paddlex.dist
- python314Packages.aistudio-sdk
- python314Packages.aistudio-sdk.dist
- python314Packages.bce-python-sdk
- python314Packages.bce-python-sdk.dist
- python314Packages.paddlex
- python314Packages.paddlex.dist
