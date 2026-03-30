From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdxgen: remove unnecessasry xcbuild
Date: Mon, 30 Mar 2026 00:50:56 +0000
Message-ID: <502986.c4151498284@nixpkgs.nixlore.dev>
In-Reply-To: <502986@nixpkgs.nixlore.dev>
References: <502986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502986#issuecomment-4151498284
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#502986](https://github.com/NixOS/nixpkgs/pull/502986)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502986`
Commit: [`12a6b362611290f616bd4f0a94456d343f984ab0`](https://github.com/NixOS/nixpkgs/commit/12a6b362611290f616bd4f0a94456d343f984ab0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12a6b362611290f616bd4f0a94456d343f984ab0..pull/502986/head))
Merge: [`05217a80b738303441b65107147a5b859edb5497`](https://github.com/NixOS/nixpkgs/commit/05217a80b738303441b65107147a5b859edb5497)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23722519952

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502986-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3bypsvh5d0daxydzkj7l0r467q7c4a4b-cdxgen-11.10.0 \
  /nix/store/hbrwqvmap8fw3gm19q88wni0h82j2r42-dep-scan-6.1.0 \
  /nix/store/kcs7hki7llagnn4j6mi7wpds6hff1gph-dep-scan-6.1.0-dist
```
---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 3 packages built:

- cdxgen
- dep-scan
- dep-scan.dist
