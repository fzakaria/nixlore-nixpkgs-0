From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ipyniivue: add package-lock.json
Date: Sat, 16 May 2026 18:03:51 +0000
Message-ID: <509991.c4467698145@nixpkgs.nixlore.dev>
In-Reply-To: <509991@nixpkgs.nixlore.dev>
References: <509991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509991#issuecomment-4467698145
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509991`
Commit: [`e9c6c029ee79d718e7801a179e6268248386d8aa`](https://github.com/NixOS/nixpkgs/commit/e9c6c029ee79d718e7801a179e6268248386d8aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e9c6c029ee79d718e7801a179e6268248386d8aa..pull/509991/head))
Merge: [`72fe93bf26d1e1afff23c66f81ce4ae55634cb4f`](https://github.com/NixOS/nixpkgs/commit/72fe93bf26d1e1afff23c66f81ce4ae55634cb4f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25968951548

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509991-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cknxzh14xq79cw375igv7nzv3csfb13p-python3.13-ipyniivue-2.4.4 \
  /nix/store/0hfybfrgk00i24xjxn6xplykb0w9ync9-python3.13-ipyniivue-2.4.4-dist \
  /nix/store/yicqbz39j8ya81h4bvxb76wwckw8vqgr-python3.14-ipyniivue-2.4.4 \
  /nix/store/5f63pqsqpc5h3vhjdn0i00ghrmb0inj3-python3.14-ipyniivue-2.4.4-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509991-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/54cx6hf3m6lwhmnggm3m02isb44835c0-python3.13-ipyniivue-2.4.4 \
  /nix/store/z66wj2ihdhia83h7xq7j5dzidr8r2j6s-python3.13-ipyniivue-2.4.4-dist \
  /nix/store/v935vk87kysx055aag3zsl0smy76p9nr-python3.14-ipyniivue-2.4.4 \
  /nix/store/ak0xm53wbsz8v4lrv2li1ids8sagl46y-python3.14-ipyniivue-2.4.4-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509991-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hddnldnifkdcvk024c6mb55iklc8k6fi-python3.13-ipyniivue-2.4.4 \
  /nix/store/9rn2n6ak6cqm2mxlhhl9ss3i6jcchzrk-python3.13-ipyniivue-2.4.4-dist \
  /nix/store/k2rishwr1g6ci0wk5fzki86di1jlwdxi-python3.14-ipyniivue-2.4.4 \
  /nix/store/a7iq89jcnk1mhakw6k6wwrnhxri8xvw5-python3.14-ipyniivue-2.4.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509991-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9jwvcjbygrbkqdp5mlf9cicvacmyvgld-python3.13-ipyniivue-2.4.4 \
  /nix/store/rg4ylq0zszklgbzkk1pk1ak8w59f652v-python3.13-ipyniivue-2.4.4-dist \
  /nix/store/d9cfmz704h1yjjkcimx0p51rg4l5lmf5-python3.14-ipyniivue-2.4.4 \
  /nix/store/wsbsa0p94m5nhjb7zbvcv00d2f6axrph-python3.14-ipyniivue-2.4.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.ipyniivue
- python313Packages.ipyniivue.dist
- python314Packages.ipyniivue
- python314Packages.ipyniivue.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.ipyniivue
- python313Packages.ipyniivue.dist
- python314Packages.ipyniivue
- python314Packages.ipyniivue.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.ipyniivue
- python313Packages.ipyniivue.dist
- python314Packages.ipyniivue
- python314Packages.ipyniivue.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.ipyniivue
- python313Packages.ipyniivue.dist
- python314Packages.ipyniivue
- python314Packages.ipyniivue.dist
