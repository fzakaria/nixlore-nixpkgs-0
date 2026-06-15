From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tombi: 1.1.2 -> 1.1.3
Date: Mon, 15 Jun 2026 14:48:14 +0000
Message-ID: <531943.c4709148867@nixpkgs.nixlore.dev>
In-Reply-To: <531943@nixpkgs.nixlore.dev>
References: <531943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531943#issuecomment-4709148867
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`7095f96`](https://github.com/Defelo/nixpkgs-review-gha/commit/7095f966ab4fc67ccf3e487ae3c0ce4ab45d4874))

Command: `nixpkgs-review pr 531943`
Commit: [`62da410f886286911999e62086c3b22bc9f6925f`](https://github.com/NixOS/nixpkgs/commit/62da410f886286911999e62086c3b22bc9f6925f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/62da410f886286911999e62086c3b22bc9f6925f..pull/531943/head))
Merge: [`4ba31a3429edabf0e389e1dc39fb75a2fc19c752`](https://github.com/NixOS/nixpkgs/commit/4ba31a3429edabf0e389e1dc39fb75a2fc19c752)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/27553933153/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/nq4bbfi91wqsqhvjqli080s40ia0dgnx-tombi-1.1.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/qqgyj9dlvxnpxkwivg5wjwcnrz3a51wi-tombi-1.1.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/8yh5n65y4lca550j06yjv3j9mqdswpl2-tombi-1.1.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tombi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tombi

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tombi
