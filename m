From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: 2.79.3 -> 2.81.10
Date: Sat, 06 Dec 2025 03:23:42 +0000
Message-ID: <444337.c3619398648@nixpkgs.nixlore.dev>
In-Reply-To: <444337@nixpkgs.nixlore.dev>
References: <444337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444337#issuecomment-3619398648
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#444337](https://github.com/NixOS/nixpkgs/pull/444337)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444337`
Commit: [`f77a7887c454a4f4744bac7c34bf00e5940d5ce5`](https://github.com/NixOS/nixpkgs/commit/f77a7887c454a4f4744bac7c34bf00e5940d5ce5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f77a7887c454a4f4744bac7c34bf00e5940d5ce5..pull/444337/head))
Merge: [`c90f4ee72abbe83c46c4b0115fb25520b3a27ab5`](https://github.com/NixOS/nixpkgs/commit/c90f4ee72abbe83c46c4b0115fb25520b3a27ab5)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19980845905

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444337-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/v6sln2g8q4zn2vpb8ps3gi6r59b82zp0-faust-2.81.10 \
  /nix/store/ps4ahrh6incsvlx4x3jviblh9x1fnxa2-faust2alqt-2.81.10 \
  /nix/store/5mhivd4v1jcp7r7zw2h6pfysshcpqxf7-faust2alsa-2.81.10 \
  /nix/store/q9n03q3y7q53ficnpwylmvqyiam0fnmn-faust2csound-2.81.10 \
  /nix/store/xsgrxpi8lg4kccmgyvqn2zjlxsw8z22q-faust2firefox-2.81.10 \
  /nix/store/wqq9d29a0nr2ay1p5mhw4aqn7g830xjk-faust2jack-2.81.10 \
  /nix/store/9094al51q74gc0991mv1zign11ns5ar7-faust2jackrust-2.81.10 \
  /nix/store/ysj8g5qw4drr08wkl9n2qgcfb4846s94-faust2jaqt-2.81.10 \
  /nix/store/ify2bh2hiznqmphvvqfx8am3lsxwff1l-faust2ladspa-2.81.10 \
  /nix/store/cdvn8d32j8wzymi4zn52n93rj8xam0jv-faust2lv2-2.81.10 \
  /nix/store/jxcjbakqir322x95cycm8bqavvz1vyk5-faust2sc.py-2.81.10 \
  /nix/store/34ma6s3dpkrcaqhibzb11fyv7qn5n5gs-faustPhysicalModeling-2.79.3 \
  /nix/store/yqq78dcwznhm2zp6wpnllsamk1r364f2-faustlive-2.5.17 \
  /nix/store/l6x13qc561x6b2n78d8516ar3mqwmkr9-guitarix-0.46.0 \
  /nix/store/j6qhpgcy2rr5mj1axc4ggh8jb4y9kw17-kapitonov-plugins-pack-1.2.1 \
  /nix/store/5cdr4wkbabwj760y58bp60mpk4hqmfcr-CharacterCompressor-0.3.3 \
  /nix/store/jln4vg8q2aa1qf776qqgnjarwcsdxlzm-CompBus-1.1.1 \
  /nix/store/c0zwq15p26lxqln3k87k6jh72m365910-constant-detune-chorus-0.1.3 \
  /nix/store/yy6v0j8h8k42ab8bs8b6g3drrxqc77ak-LazyLimiter-0.3.2 \
  /nix/store/c98qq0m8f2n8bp09nxfigy8y45zvwi80-MBdistortion-1.1.1 \
  /nix/store/zrx1qqg2cmj488wsr2c94h5a1kh2dvkz-RhythmDelay-2.1 \
  /nix/store/566s0rx4g7msi1zx21cnb6fas0ilxf8x-VoiceOfFaust-1.1.7 \
  /nix/store/pijh8cnjx6bd5ga8lkafqk61679kacl0-faustCompressors-1.2 \
  /nix/store/cysq8yrsll97bmzqn792a9i2gkad7sys-pluginUtils-1.1 \
  /nix/store/6g282ksk3by9i1fkfdwzjgzgdjy4chg0-shelfMultiBand-0.6.1 \
  /nix/store/xdb34y9wyr3grpajc064ihipr49abwr6-mooSpace-0-unstable-2020-06-10 \
  /nix/store/663sbqdccmzy4lr3l4pbx90j6v0nxg05-mephisto-0.18.2 \
  /nix/store/xj8c7sc0i1s3m5hcmm8pl26imig1ngcw-Tambura-1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444337-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fvy2qy0zmapngrbw15hn6lsc6n5n4r9n-faust-2.81.10 \
  /nix/store/fzbx5dk7dcwxb7rq7pkr5rzhrnfs5iv3-faust2alqt-2.81.10 \
  /nix/store/1jha26jsdcnlf7b33hcqr2yav2mz0gxd-faust2alsa-2.81.10 \
  /nix/store/pkr6p5qckmq6sqbgiaypd9dgnh8ag0c8-faust2csound-2.81.10 \
  /nix/store/xqax9flhi8cgbhaaqz31lxp2vwyiwwbk-faust2firefox-2.81.10 \
  /nix/store/1mk39ywr47lmk0z4xlqhxbgqym587yxk-faust2jack-2.81.10 \
  /nix/store/3qrg50w18a7q7hiah46zw4pin0jbzi69-faust2jackrust-2.81.10 \
  /nix/store/zr3sbjygi2q3q60l9ajkjskvs613vv38-faust2jaqt-2.81.10 \
  /nix/store/439ialai63c8n4f8d40kb4c85his82ls-faust2ladspa-2.81.10 \
  /nix/store/yz8nw2kz6m33y9w3rqvbpg8zqgwd2aki-faust2lv2-2.81.10 \
  /nix/store/mj4if0zq93c9smhl5qa6n5fryml6jfrd-faust2sc.py-2.81.10 \
  /nix/store/k2xmq0lm26g2dx8yyc7k4axgb3l3q73x-faustPhysicalModeling-2.79.3 \
  /nix/store/ldzyi6qwizyqjz7xjnnf38wpp3rcyx59-faustlive-2.5.17 \
  /nix/store/65wg1a765a6c1rl8869kv0flzz7q8lch-guitarix-0.46.0 \
  /nix/store/7vnx1wdkp1zpkqrz8hswxwfwz6qjxqy8-kapitonov-plugins-pack-1.2.1 \
  /nix/store/5g6xnmzm6gxa29bfc6is6rg40j28z1bn-CharacterCompressor-0.3.3 \
  /nix/store/31gm5f28vc26v2r7kaqm4d6ra41wfpp1-CompBus-1.1.1 \
  /nix/store/kq59rwkmyzny49fzvf8nd4820g8g2bpx-constant-detune-chorus-0.1.3 \
  /nix/store/c35y5bd635hb52k0vfqrg7f8r8pkrky0-LazyLimiter-0.3.2 \
  /nix/store/g67lwcsrplnan1rnfcmcd7mvn83r3bvl-MBdistortion-1.1.1 \
  /nix/store/lizqzbnkhmvzny3l9850nkgfb8m4lz7n-RhythmDelay-2.1 \
  /nix/store/fhyi84fq4kqxjp6d3jk1rwyqf6y31a9i-faustCompressors-1.2 \
  /nix/store/4swkdj29j4zpa9qgb7gcwvjwgi6wgp3h-pluginUtils-1.1 \
  /nix/store/0b2452nvsc2diasdvj390j9z1wamyamx-shelfMultiBand-0.6.1 \
  /nix/store/zq9dpb3mlgcd2kdfm7xgmw4vzhvyn8sg-mooSpace-0-unstable-2020-06-10 \
  /nix/store/as0r713dy51qsv3iix6gxjl2h6gakmx4-mephisto-0.18.2 \
  /nix/store/iy4pl3d7zhi9395g6n57s1z9kp055x49-Tambura-1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444337-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/g9icpkjkvx2cprxrpwz4833d9kv8vcmi-faust-2.81.10 \
  /nix/store/32p42drpzpk0ifx5khvlfk5a4bq8lpll-faust2firefox-2.81.10 \
  /nix/store/k2an7mdpwg3yhf0m6a2jlv7nj0nc081h-faust2jackrust-2.81.10 \
  /nix/store/vdb5w81yws7y9k9krd8584gdadmzgznv-faust2ladspa-2.81.10 \
  /nix/store/hg75xg1drivhs45icahrq9zkcrz03y9b-faust2lv2-2.81.10
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444337-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cl2n98v14c559sv1x6pq93q0jpngfy12-faust-2.81.10 \
  /nix/store/7hq8yjdikwn9rvbmc4wjk4agafxbvw7g-faust2firefox-2.81.10 \
  /nix/store/hzlwqxrlapgj0pjiy9xpnf5nw2zzc2xn-faust2jackrust-2.81.10 \
  /nix/store/aw269q7kj0dxlkb7zb3g6mhc6267l1np-faust2ladspa-2.81.10 \
  /nix/store/2b93hcrvbpl6d3xkvvrxlin7ssds97wn-faust2lv2-2.81.10
```
---
### `x86_64-linux`

  :white_check_mark: 28 packages built:

- faust (faust2)
- faust2alqt
- faust2alsa
- faust2csound
- faust2firefox
- faust2jack
- faust2jackrust
- faust2jaqt
- faust2ladspa
- faust2lv2
- faust2sc
- faustPhysicalModeling
- faustlive
- guitarix
- kapitonov-plugins-pack
- magnetophonDSP.CharacterCompressor
- magnetophonDSP.CompBus
- magnetophonDSP.ConstantDetuneChorus
- magnetophonDSP.LazyLimiter
- magnetophonDSP.MBdistortion
- magnetophonDSP.RhythmDelay
- magnetophonDSP.VoiceOfFaust
- magnetophonDSP.faustCompressors
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
- mooSpace
- open-music-kontrollers.mephisto
- tambura

---
### `aarch64-linux`

  :white_check_mark: 27 packages built:

- faust (faust2)
- faust2alqt
- faust2alsa
- faust2csound
- faust2firefox
- faust2jack
- faust2jackrust
- faust2jaqt
- faust2ladspa
- faust2lv2
- faust2sc
- faustPhysicalModeling
- faustlive
- guitarix
- kapitonov-plugins-pack
- magnetophonDSP.CharacterCompressor
- magnetophonDSP.CompBus
- magnetophonDSP.ConstantDetuneChorus
- magnetophonDSP.LazyLimiter
- magnetophonDSP.MBdistortion
- magnetophonDSP.RhythmDelay
- magnetophonDSP.faustCompressors
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
- mooSpace
- open-music-kontrollers.mephisto
- tambura

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 5 packages built:

- faust (faust2)
- faust2firefox
- faust2jackrust
- faust2ladspa
- faust2lv2

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 5 packages built:

- faust (faust2)
- faust2firefox
- faust2jackrust
- faust2ladspa
- faust2lv2
