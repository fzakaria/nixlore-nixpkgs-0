From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goreleaser: enable structuredAttrs
Date: Tue, 27 Oct 2026 01:01:49 +0000
Message-ID: <579467.c6431093211@nixpkgs.nixlore.dev>
In-Reply-To: <579467@nixpkgs.nixlore.dev>
References: <579467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579467#issuecomment-6431093211
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 579467`
Commit: [`fccc3a392fd88a11b6b490610b6e2cf89fec4171`](https://github.com/NixOS/nixpkgs/commit/fccc3a392fd88a11b6b490610b6e2cf89fec4171) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fccc3a392fd88a11b6b490610b6e2cf89fec4171..pull/579467/head))
Merge: [`4db5fa5a17ba1fd164e0ca517ac01143d5821c73`](https://github.com/NixOS/nixpkgs/commit/4db5fa5a17ba1fd164e0ca517ac01143d5821c73)

Triggered by @rntpts (325411005)
Logs: https://github.com/rntpts/nixpkgs-review-gha/actions/runs/40429469774/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/r7vf7c2k69kldy8zqy40hc7hrk4r7fkr-goreleaser-2.17.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/jps9d40h0yfbsrjbkampvj6mp78k826p-goreleaser-2.17.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/f6iv5b3vm5vmm68mbd6xv7rmzn7gaz8a-goreleaser-2.17.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- goreleaser

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- goreleaser

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- goreleaser
