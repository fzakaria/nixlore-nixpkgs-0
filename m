From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] asciidoctor-with-extensions: 2.0.23 -> 2.0.26
Date: Mon, 24 Nov 2025 23:29:50 +0000
Message-ID: <464714.c3573149665@nixpkgs.nixlore.dev>
In-Reply-To: <464714@nixpkgs.nixlore.dev>
References: <464714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464714#issuecomment-3573149665
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464714`
Commit: [`98df856ec5b1ca5092a532bc7d6f6730a079d451`](https://github.com/NixOS/nixpkgs/commit/98df856ec5b1ca5092a532bc7d6f6730a079d451) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98df856ec5b1ca5092a532bc7d6f6730a079d451..pull/464714/head))
Merge: [`c35a9a8dcdbfe55434c4a49f9f3a0b677d581871`](https://github.com/NixOS/nixpkgs/commit/c35a9a8dcdbfe55434c4a49f9f3a0b677d581871)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19651039386

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464714-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ml4q6bdmp7hm181k1d8laq42dyw34gk9-asciidoctor-2.0.26 \
  /nix/store/cwg5cfv32sb4q55c2fwvw5yspzadyjg4-tsduck-3.40-4165
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464714-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/j2x1avhhi2bsnvnpdw0cff4pn83rvryr-asciidoctor-2.0.26 \
  /nix/store/93d1pfn37qw8lsk8injgavr9px8ziiz3-tsduck-3.40-4165
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464714-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/b6c4lqbhax0fq9r7g5815v22a5kv5n4y-asciidoctor-2.0.26 \
  /nix/store/1lwjvyckvizhf90hap291rgc06dks1qp-tsduck-3.40-4165
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464714-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a5ias8njzh1s8pli5sigqbmg35aslws7-asciidoctor-2.0.26 \
  /nix/store/rwphvsahrvidb7x8667x2vgnlf4x6qdm-tsduck-3.40-4165
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- asciidoctor-with-extensions
- tsduck

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- asciidoctor-with-extensions
- tsduck

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- asciidoctor-with-extensions
- tsduck

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- asciidoctor-with-extensions
- tsduck
