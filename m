From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xmpppy: 0.7.2 -> 0.7.3
Date: Wed, 11 Feb 2026 22:19:59 +0000
Message-ID: <489539.c3887543516@nixpkgs.nixlore.dev>
In-Reply-To: <489539@nixpkgs.nixlore.dev>
References: <489539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489539#issuecomment-3887543516
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489539`
Commit: [`7a2450383c0f845cafb4e4071922d3a6998d6fb4`](https://github.com/NixOS/nixpkgs/commit/7a2450383c0f845cafb4e4071922d3a6998d6fb4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7a2450383c0f845cafb4e4071922d3a6998d6fb4..pull/489539/head))
Merge: [`2514f10e179c1fd3d30d7e2acce9de0a4c4f7409`](https://github.com/NixOS/nixpkgs/commit/2514f10e179c1fd3d30d7e2acce9de0a4c4f7409)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21924417955

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489539-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wcgq66wamvcjvk0jp7ifrv0xfldx2qpp-moodle-dl-2.3.13 \
  /nix/store/sv2bxzzylbcfq65a7bm5pjjdg9f9s8xm-moodle-dl-2.3.13-dist \
  /nix/store/g5j9vzlkb2qf2bkcwqgi7nlwlicqkwv9-python3.13-xmpppy-0.7.3 \
  /nix/store/dnycwlgvym9q0wmnrd99hmfh1vc04m54-python3.13-xmpppy-0.7.3-dist \
  /nix/store/0zvhawzxf2sxrmp1mndgymcal28bjk2b-python3.14-xmpppy-0.7.3 \
  /nix/store/27272jpy5dgyqw19366qnkkzb3drp7lx-python3.14-xmpppy-0.7.3-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489539-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xhxlqxd9nmgs9ysf6g512cdmgl8xnqyi-moodle-dl-2.3.13 \
  /nix/store/g3cp3qlriga3ypcilhm48w3krzagkasp-moodle-dl-2.3.13-dist \
  /nix/store/qlz9yvwbs276jnxvl0nazj27hj7wsfch-python3.13-xmpppy-0.7.3 \
  /nix/store/x6589jvkc7p6hqwnngn034xcjcprkybh-python3.13-xmpppy-0.7.3-dist \
  /nix/store/694v39s5f7i1lbn1pg23f1wvycka40rs-python3.14-xmpppy-0.7.3 \
  /nix/store/x815d1xnxn7x02h2584bdzq5wkzdnva0-python3.14-xmpppy-0.7.3-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-489539-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/c18jwa4r9rvsnyhbr9kf8li58xxas0cg-moodle-dl-2.3.13 \
  /nix/store/0b4hkl7q6lx2jln0sg49wiig14vd66rc-moodle-dl-2.3.13-dist \
  /nix/store/v3hf1qqyy1lpnadlvj83q8xqnyp3sswz-python3.13-xmpppy-0.7.3 \
  /nix/store/jqpvr18vzgn1k4s0f826rhqwjhkvrvcq-python3.13-xmpppy-0.7.3-dist \
  /nix/store/lyyx4gb9g32k9zv3j23acs67bz90d88f-python3.14-xmpppy-0.7.3 \
  /nix/store/q5s1yirhciqlksk1s8l3vdzgnzhysn0v-python3.14-xmpppy-0.7.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-489539-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lw6y85b8zq752adlnv1l44ggyh4clvkx-moodle-dl-2.3.13 \
  /nix/store/4mb3j0w3qn6b21793zbs6fm7qfrjxivi-moodle-dl-2.3.13-dist \
  /nix/store/r77045yjsfg8afschr1q7ysjnc8vh0hb-python3.13-xmpppy-0.7.3 \
  /nix/store/gh9d2y1n9x8br5vlmv6zn0wrlqv3npcd-python3.13-xmpppy-0.7.3-dist \
  /nix/store/4idcfnhkwnxwr8fqlk2ppqph8b01h5qf-python3.14-xmpppy-0.7.3 \
  /nix/store/vr2k7m4vl4qi2p8wk2z9whyhws5z4d8j-python3.14-xmpppy-0.7.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- moodle-dl
- moodle-dl.dist
- python313Packages.xmpppy
- python313Packages.xmpppy.dist
- python314Packages.xmpppy
- python314Packages.xmpppy.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- moodle-dl
- moodle-dl.dist
- python313Packages.xmpppy
- python313Packages.xmpppy.dist
- python314Packages.xmpppy
- python314Packages.xmpppy.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- moodle-dl
- moodle-dl.dist
- python313Packages.xmpppy
- python313Packages.xmpppy.dist
- python314Packages.xmpppy
- python314Packages.xmpppy.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- moodle-dl
- moodle-dl.dist
- python313Packages.xmpppy
- python313Packages.xmpppy.dist
- python314Packages.xmpppy
- python314Packages.xmpppy.dist
