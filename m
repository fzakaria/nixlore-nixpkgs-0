From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.copier: 9.11.3 -> 9.14.0
Date: Sat, 21 Mar 2026 03:29:56 +0000
Message-ID: <492901.c4102049766@nixpkgs.nixlore.dev>
In-Reply-To: <492901@nixpkgs.nixlore.dev>
References: <492901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492901#issuecomment-4102049766
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492901`
Commit: [`588630f1d74c02fc18216ae31640abedefdf41eb`](https://github.com/NixOS/nixpkgs/commit/588630f1d74c02fc18216ae31640abedefdf41eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/588630f1d74c02fc18216ae31640abedefdf41eb..pull/492901/head))
Merge: [`5e070460f95b95bceb1e8c032194dca5af413181`](https://github.com/NixOS/nixpkgs/commit/5e070460f95b95bceb1e8c032194dca5af413181)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23370962367

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-492901-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yfb900q1m5q80cf7igiz739rskhxkclz-python3.13-copier-9.14.0 \
  /nix/store/mynknlkvmp01dnc5lz94z6xki2q4264z-python3.13-copier-9.14.0-dist \
  /nix/store/aar13c499k144cvz5h0j2cwq3jqsngbw-python3.13-copier-template-tester-2.2.0 \
  /nix/store/i3wjgd7j2glkvvim6w5ds8cq2a1dbdgc-python3.13-copier-template-tester-2.2.0-dist \
  /nix/store/x7fgswq5yqm3izjgzw73q537d4ff6xh9-python3.14-copier-template-tester-2.2.0 \
  /nix/store/fkshgb8jwpbqzbw7qf3w84ymq5vd11sm-python3.14-copier-template-tester-2.2.0-dist \
  /nix/store/darl5sj7xdk4qy640vywhj6a4r4gppdz-python3.14-copier-9.14.0 \
  /nix/store/mrjzryk2n09rbq6nand3r430jbbcz92m-python3.14-copier-9.14.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-492901-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/v1vfy700m1b72d37zyvz3npfmhh5c81v-python3.13-copier-9.14.0 \
  /nix/store/prn1p6j01w45halrhk173b6x4l0iqsdv-python3.13-copier-9.14.0-dist \
  /nix/store/nl483liqywl1fh9wk4kns2a3gcckgkpq-python3.13-copier-template-tester-2.2.0 \
  /nix/store/qchcv1kw7vjypnj77pwpdkjnw8sn4mii-python3.13-copier-template-tester-2.2.0-dist \
  /nix/store/my8xwmvvd1hfzc647ybhj67y1ixpf53i-python3.14-copier-9.14.0 \
  /nix/store/qc5xjb6wj0m8ji2znfmbgbf26fagqxim-python3.14-copier-template-tester-2.2.0 \
  /nix/store/n82wi9wr13kfj2azly7xkmyqrf4ffw5r-python3.14-copier-template-tester-2.2.0-dist \
  /nix/store/ghdjzvcdn0r5s2nlaggj5zqcz7vd2sg6-python3.14-copier-9.14.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-492901-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3mg5cd5qrnc1w1nyj5k73lwzwbnb5ay2-python3.13-copier-9.14.0 \
  /nix/store/2cpq96ywarf9hw0wgj5f6wg4i7abgkpn-python3.13-copier-9.14.0-dist \
  /nix/store/39xa9wq2i5aj1jyz4lxg9rbx5i6b05ni-python3.13-copier-template-tester-2.2.0 \
  /nix/store/ld81gkadyc34iil0aq0zp18bx5mk7slr-python3.13-copier-template-tester-2.2.0-dist \
  /nix/store/k926sv8fx4z0jlijci89dhapi6lxlw44-python3.14-copier-template-tester-2.2.0 \
  /nix/store/ws3i7kv5sxhx0brjfflkmrnyywshgkrm-python3.14-copier-template-tester-2.2.0-dist \
  /nix/store/qli6dg0pkxp9d5ng0i6w79sf5a4pd18z-python3.14-copier-9.14.0 \
  /nix/store/f5dh6c01lkwn56nyih68wf6vrdk1f1ii-python3.14-copier-9.14.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-492901-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/02pp7mflqrsrvc2kgr2yg5g3qkc0hwda-python3.13-copier-9.14.0 \
  /nix/store/jwsm2fiay5dmbq366s8hjcpfh24ivphd-python3.13-copier-9.14.0-dist \
  /nix/store/wnkzm6ibpq1il9innvsprmaajasg8z5q-python3.13-copier-template-tester-2.2.0 \
  /nix/store/21jhfvqhp7gdzfhi2rid9ck1z5zl8ksc-python3.13-copier-template-tester-2.2.0-dist \
  /nix/store/fhzwiy47sqmr6zki1018mnkkgp06gxxw-python3.14-copier-9.14.0 \
  /nix/store/2k787anzhl3asf7pm918vrac55gdbznm-python3.14-copier-template-tester-2.2.0 \
  /nix/store/3ryd2r51y9s690pdiz6wzyj743b1sh6m-python3.14-copier-template-tester-2.2.0-dist \
  /nix/store/ddyasmd96iwfs6xs7ij5w6jflcfsdj01-python3.14-copier-9.14.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- copier (python313Packages.copier)
- copier.dist (python313Packages.copier.dist)
- python313Packages.copier-template-tester
- python313Packages.copier-template-tester.dist
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.copier-template-tester.dist
- python314Packages.copier.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- copier (python313Packages.copier)
- copier.dist (python313Packages.copier.dist)
- python313Packages.copier-template-tester
- python313Packages.copier-template-tester.dist
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.copier-template-tester.dist
- python314Packages.copier.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- copier (python313Packages.copier)
- copier.dist (python313Packages.copier.dist)
- python313Packages.copier-template-tester
- python313Packages.copier-template-tester.dist
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.copier-template-tester.dist
- python314Packages.copier.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- copier (python313Packages.copier)
- copier.dist (python313Packages.copier.dist)
- python313Packages.copier-template-tester
- python313Packages.copier-template-tester.dist
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.copier-template-tester.dist
- python314Packages.copier.dist
