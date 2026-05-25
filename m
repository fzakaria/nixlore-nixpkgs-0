From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.aiotarfile: skip tests on python 3.14
Date: Mon, 25 May 2026 02:29:08 +0000
Message-ID: <523836.c4531064363@nixpkgs.nixlore.dev>
In-Reply-To: <523836@nixpkgs.nixlore.dev>
References: <523836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523836#issuecomment-4531064363
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523836`
Commit: [`0d3b353aaf7a9cb1b7f0237c28dd346b6b9eff73`](https://github.com/NixOS/nixpkgs/commit/0d3b353aaf7a9cb1b7f0237c28dd346b6b9eff73) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d3b353aaf7a9cb1b7f0237c28dd346b6b9eff73..pull/523836/head))
Merge: [`ccb147b13626341791fd4b3e595740132a27aa13`](https://github.com/NixOS/nixpkgs/commit/ccb147b13626341791fd4b3e595740132a27aa13)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/26379884839

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523836-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q17q3l0hp789sssg70j92293rb2zjs2z-python3.14-aiotarfile-0.5.2 \
  /nix/store/r0fxwpmqavkqsfdb4cl6ipx7jbnqrvkq-python3.14-aiotarfile-0.5.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523836-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/d74qwzfxnb2g1227vz7lzv50l0nzxsfz-python3.14-aiotarfile-0.5.2 \
  /nix/store/88hlqxb2l3d2i8xy9xaa7jx6lhcrjc8a-python3.14-aiotarfile-0.5.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523836-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/is7q9rhyhszfmxmw1y4h2b1gsp8yaby7-python3.14-aiotarfile-0.5.2 \
  /nix/store/2b5a4ihxlncp13y4pvakfd71dhmafnz8-python3.14-aiotarfile-0.5.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523836-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9vy4dm1a7yyaap7r0c39cnvw7wbfpva1-python3.14-aiotarfile-0.5.2 \
  /nix/store/8miz2w0v23v6s2mhp784h8k49b8rqvkc-python3.14-aiotarfile-0.5.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- python314Packages.aiotarfile

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- python314Packages.aiotarfile

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- python314Packages.aiotarfile

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- python314Packages.aiotarfile
