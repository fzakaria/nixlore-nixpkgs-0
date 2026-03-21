From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.{tenable,faraday-agent-parameters-types},faraday-agent-dispatcher: fix build
Date: Sat, 21 Mar 2026 02:52:37 +0000
Message-ID: <499385.c4101936276@nixpkgs.nixlore.dev>
In-Reply-To: <499385@nixpkgs.nixlore.dev>
References: <499385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499385#issuecomment-4101936276
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499385`
Commit: [`a6808eb627c68209b5977e9945b5f53d1e47f02f`](https://github.com/NixOS/nixpkgs/commit/a6808eb627c68209b5977e9945b5f53d1e47f02f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a6808eb627c68209b5977e9945b5f53d1e47f02f..pull/499385/head))
Merge: [`931d96a25b83c042a68a89f15c48d83362e8e1f0`](https://github.com/NixOS/nixpkgs/commit/931d96a25b83c042a68a89f15c48d83362e8e1f0)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23370321836

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499385-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/sl1i2258cpfq5dcn08zcz1n5fqcjsb4r-audiness-0.5.0 \
  /nix/store/xdc36yc1wxs9p2wd1nk795pgxl9s4zc5-audiness-0.5.0-dist \
  /nix/store/gsiclypqjjw650bdiidcz0dn91pdzyy5-faraday-agent-dispatcher-3.9.1 \
  /nix/store/l0hbm17rckz322vhc38mkdlydyjfbvfa-faraday-agent-dispatcher-3.9.1-dist \
  /nix/store/8smaixbqr7kzbp710ik9p147f2kv5jqw-python3.13-faraday-agent-parameters-types-1.9.1 \
  /nix/store/9g68dw3ay4j8srrmavvdqb3rv8ji514q-python3.13-faraday-agent-parameters-types-1.9.1-dist \
  /nix/store/1a6pci48vadbcgggkifl4q6x1q9cwngk-python3.13-pytenable-1.9.0 \
  /nix/store/fm5jiibbmzp0xjvwxmgbz0pa935vlmhk-python3.13-pytenable-1.9.0-dist \
  /nix/store/vd806pg4hnqzhq8cn3g8m2bszr0536qm-python3.14-faraday-agent-parameters-types-1.9.1 \
  /nix/store/58dd7nabprpwkj8qdwyg4v9n14kvldrv-python3.14-faraday-agent-parameters-types-1.9.1-dist \
  /nix/store/y3bbcc2j6vrzxry2fpc80hllw1nwv0ci-python3.14-pytenable-1.9.0 \
  /nix/store/qqrdzalskc1892drdsvbxdag3s0bd051-python3.14-pytenable-1.9.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499385-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/k9q33r8v3fb2ahigya502nr3wl691l84-audiness-0.5.0 \
  /nix/store/9khclky89vhjn2hfk9s8h0mdavxv328q-audiness-0.5.0-dist \
  /nix/store/18ky8m8fz57z8z4gwdary181ld2dyxh6-faraday-agent-dispatcher-3.9.1 \
  /nix/store/cx47a82yjlc1axsha2f29x40dsw5yzyg-faraday-agent-dispatcher-3.9.1-dist \
  /nix/store/wnv50550kwg95lbmaw5i0v9jv2z47izm-python3.13-faraday-agent-parameters-types-1.9.1 \
  /nix/store/wkifgp0q7402g6ilf81yg4gzs2sq5f1q-python3.13-faraday-agent-parameters-types-1.9.1-dist \
  /nix/store/l4w5d92km54a5kaxmalcnw3igb8as99y-python3.13-pytenable-1.9.0 \
  /nix/store/wqrcbb4qkxwidgjpwndzc6vk3j2y5wfn-python3.13-pytenable-1.9.0-dist \
  /nix/store/knnwclqhpa3kmlalnqzlaz7khsndxcdd-python3.14-faraday-agent-parameters-types-1.9.1 \
  /nix/store/spyzhy6ssjxadx0rm61yjivqffdggz9l-python3.14-faraday-agent-parameters-types-1.9.1-dist \
  /nix/store/547gq4gnd45rqwmjjdkw9j7cxhsv668v-python3.14-pytenable-1.9.0 \
  /nix/store/ar820hcskx34k8vqanz8jfbzfax2rypv-python3.14-pytenable-1.9.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499385-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jcwmza92vc31lj3vw6nvrv3s5pf4c9ab-audiness-0.5.0 \
  /nix/store/2b122qxsgvd48rzgqwhrn3zr6xf6iagc-audiness-0.5.0-dist \
  /nix/store/63ds9nfd7kj8kfqmsbcyzs3jj952dci6-faraday-agent-dispatcher-3.9.1 \
  /nix/store/dx57yq0zdf9w434fy25qw4k0da7brykn-faraday-agent-dispatcher-3.9.1-dist \
  /nix/store/wh1axdn2bhy25h85dddzkr4qwwvmlndk-python3.13-faraday-agent-parameters-types-1.9.1 \
  /nix/store/iw6hdl503z9550s8iz8nwjq84ccsjdan-python3.13-faraday-agent-parameters-types-1.9.1-dist \
  /nix/store/z9lbds30jcal8438vggr1p4zp255cian-python3.13-pytenable-1.9.0 \
  /nix/store/dzfhflv8rakkk3310dib3v4j36gz3f6g-python3.13-pytenable-1.9.0-dist \
  /nix/store/i62a0llwg6sv70ycbsfbp9pfdv4ny9ib-python3.14-faraday-agent-parameters-types-1.9.1 \
  /nix/store/kgsllknivaqvzx8nks5xsbhnamalyd3v-python3.14-faraday-agent-parameters-types-1.9.1-dist \
  /nix/store/cigrsh2gvaigwz0yxy2fwhwrd5pgz1hl-python3.14-pytenable-1.9.0 \
  /nix/store/dkxmv07824hb0w423ji4x2n7mn0vbqcq-python3.14-pytenable-1.9.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499385-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/n1p6mkhpwm4s1jq2xra55y89hf8iw0g9-audiness-0.5.0 \
  /nix/store/bdj7nrs80d2ifgfarrfy415vqqmm5jjp-audiness-0.5.0-dist \
  /nix/store/p54gcjwirqahhqamdhnv58yv1nk68rpy-python3.13-faraday-agent-parameters-types-1.9.1 \
  /nix/store/z5fk2sjnylphy0wprz9iqa224pcrd7bj-python3.13-faraday-agent-parameters-types-1.9.1-dist \
  /nix/store/imvighvlzlbsw4c55gjkfwj7wdcm0x82-python3.13-pytenable-1.9.0 \
  /nix/store/fcg6wfyvcrryz3d3xkakic358qcpjly6-python3.13-pytenable-1.9.0-dist \
  /nix/store/nkvhkp3grb4cj4m3fxb2rhxfkrg1lzik-python3.14-faraday-agent-parameters-types-1.9.1 \
  /nix/store/v26vfrlgmsa53msv78j67jp8zcd6hhz4-python3.14-faraday-agent-parameters-types-1.9.1-dist \
  /nix/store/43igwq423bwnf8s6msga3gjfhbxvxny3-python3.14-pytenable-1.9.0 \
  /nix/store/brmyilxa1mllah90qhh0w02j8by3b9wa-python3.14-pytenable-1.9.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- audiness
- audiness.dist
- faraday-agent-dispatcher
- faraday-agent-dispatcher.dist
- python313Packages.faraday-agent-parameters-types
- python313Packages.faraday-agent-parameters-types.dist
- python313Packages.pytenable
- python313Packages.pytenable.dist
- python314Packages.faraday-agent-parameters-types
- python314Packages.faraday-agent-parameters-types.dist
- python314Packages.pytenable
- python314Packages.pytenable.dist

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- audiness
- audiness.dist
- faraday-agent-dispatcher
- faraday-agent-dispatcher.dist
- python313Packages.faraday-agent-parameters-types
- python313Packages.faraday-agent-parameters-types.dist
- python313Packages.pytenable
- python313Packages.pytenable.dist
- python314Packages.faraday-agent-parameters-types
- python314Packages.faraday-agent-parameters-types.dist
- python314Packages.pytenable
- python314Packages.pytenable.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 12 packages built:

- audiness
- audiness.dist
- faraday-agent-dispatcher
- faraday-agent-dispatcher.dist
- python313Packages.faraday-agent-parameters-types
- python313Packages.faraday-agent-parameters-types.dist
- python313Packages.pytenable
- python313Packages.pytenable.dist
- python314Packages.faraday-agent-parameters-types
- python314Packages.faraday-agent-parameters-types.dist
- python314Packages.pytenable
- python314Packages.pytenable.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- faraday-agent-dispatcher
- faraday-agent-dispatcher.dist

  :white_check_mark: 10 packages built:

- audiness
- audiness.dist
- python313Packages.faraday-agent-parameters-types
- python313Packages.faraday-agent-parameters-types.dist
- python313Packages.pytenable
- python313Packages.pytenable.dist
- python314Packages.faraday-agent-parameters-types
- python314Packages.faraday-agent-parameters-types.dist
- python314Packages.pytenable
- python314Packages.pytenable.dist
