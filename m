From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] link-grammar: 5.10.5 -> 5.13.0
Date: Sat, 16 May 2026 18:30:30 +0000
Message-ID: <517021.c4467752567@nixpkgs.nixlore.dev>
In-Reply-To: <517021@nixpkgs.nixlore.dev>
References: <517021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517021#issuecomment-4467752567
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517021  -a link-grammar.passthru.tests`
Commit: [`99e140a6c90648b04ad8809b85f43e097d46979c`](https://github.com/NixOS/nixpkgs/commit/99e140a6c90648b04ad8809b85f43e097d46979c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99e140a6c90648b04ad8809b85f43e097d46979c..pull/517021/head))
Merge: [`db514b1fed29081cd03e9d7a4a09b6f97233d7d6`](https://github.com/NixOS/nixpkgs/commit/db514b1fed29081cd03e9d7a4a09b6f97233d7d6)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25969398707

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517021-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bwdladpvnslpya47h61f2r9q6ka9ids0-link-grammar-5.13.0 \
  /nix/store/0l9k5v8fdq2wjj3by389h16k4w8km5ny-link-grammar-5.13.0-bin \
  /nix/store/npibm7nijjbf7nnlj6ygbphm0rjzkaz9-link-grammar-5.13.0-dev \
  /nix/store/12rdvhh2kvwspbacajrm20c1588kvvvn-link-grammar-5.13.0-man \
  /nix/store/m1fqxhnkxjkyda6zdw74vn0r4bxk05qh-link-grammar-quick-test
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517021-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7756frzwa1v308gmd109sc5mvk2wpqci-link-grammar-5.13.0 \
  /nix/store/4mhf5kh17k1s61qh2dya4lwf2v36vy9v-link-grammar-5.13.0-bin \
  /nix/store/v1x0parn1hcm7mnmsxfpx63i57x4nnfn-link-grammar-5.13.0-dev \
  /nix/store/sjxnjz102mmi44gdf9jzl1sdyjp3fhcs-link-grammar-5.13.0-man \
  /nix/store/vcsy0lslfff2xhvhknng0w6ihr2bxq83-link-grammar-quick-test
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517021-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xk5n11bz0w3xcws3nbskp9f7h2n74c6i-link-grammar-5.13.0 \
  /nix/store/5h62g5rffkfdl3bjc3l6kid1i6knrgs3-link-grammar-5.13.0-bin \
  /nix/store/i7p7v56s9s74saqq6465jjdq8dp7d713-link-grammar-5.13.0-dev \
  /nix/store/jlgmm5siqwr6gf9d8xj8llsaxs8mh7sx-link-grammar-5.13.0-man \
  /nix/store/k9686mp1c1v55cgnmhsap6xlcvkd0a60-link-grammar-quick-test
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517021-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7qjgw7ki8m55yc0gqyaxi9d5ckxb21gj-link-grammar-5.13.0 \
  /nix/store/88qgckdrz6ccibl4z4w4rp80yjnryc67-link-grammar-5.13.0-bin \
  /nix/store/yrn9r5ahj78jsvr30q3nq52x2qrxialg-link-grammar-5.13.0-dev \
  /nix/store/ys3i1j2j6hwpqfhhy96dc4rds7ybkv77-link-grammar-5.13.0-man \
  /nix/store/p9s99vm8kgmspcyhphdvi3qaklm6ndc7-link-grammar-quick-test
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- link-grammar
- link-grammar.bin
- link-grammar.dev
- link-grammar.man
- link-grammar.passthru.tests.quick

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- link-grammar
- link-grammar.bin
- link-grammar.dev
- link-grammar.man
- link-grammar.passthru.tests.quick

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- link-grammar
- link-grammar.bin
- link-grammar.dev
- link-grammar.man
- link-grammar.passthru.tests.quick

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- link-grammar
- link-grammar.bin
- link-grammar.dev
- link-grammar.man
- link-grammar.passthru.tests.quick
