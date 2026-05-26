From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less: 692 -> 702
Date: Tue, 26 May 2026 00:05:54 +0000
Message-ID: <524250.c4538253985@nixpkgs.nixlore.dev>
In-Reply-To: <524250@nixpkgs.nixlore.dev>
References: <524250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524250#issuecomment-4538253985
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524250  --checkout commit -p less`
Commit: [`99c958682d291c05ae2a0a044f16aa1cdb997e9e`](https://github.com/NixOS/nixpkgs/commit/99c958682d291c05ae2a0a044f16aa1cdb997e9e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99c958682d291c05ae2a0a044f16aa1cdb997e9e..pull/524250/head))
Merge: [`baf8988f9c54bedca41c598eacfea1ed22d1eb70`](https://github.com/NixOS/nixpkgs/commit/baf8988f9c54bedca41c598eacfea1ed22d1eb70)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/26424700961

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-524250-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wyw9xs4qygv2skhj96fkss9agrrl3jcs-less-702 \
  /nix/store/c2a7dy58rpsrlc4i0v90db06jg1px9ra-less-702-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-524250-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q94ki9h7n6c58987n6qd2265m09k8n7l-less-702 \
  /nix/store/1f1yi804ys3ckdhblg58znfsb0a7hprm-less-702-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-524250-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/45ypl08ac4bfvc1807gqwd2h8xc6ibvf-less-702 \
  /nix/store/h1hg2n1gmki2ncrha0rr6z56sajnby91-less-702-man
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- less

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- less

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- less

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- less
