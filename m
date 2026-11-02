From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] golangci-lint: 2.13.2 -> 2.14.0
Date: Mon, 02 Nov 2026 11:59:19 +0000
Message-ID: <582153.c6576580533@nixpkgs.nixlore.dev>
In-Reply-To: <582153@nixpkgs.nixlore.dev>
References: <582153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582153#issuecomment-6576580533
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b97195b`](https://github.com/Defelo/nixpkgs-review-gha/commit/b97195bc0662f940a3114d15a5f177bbe093cc0e))

Command: `nixpkgs-review pr 582153`
Commit: [`bd41e224ee8ee03cb24ed2075fe47823de6916dd`](https://github.com/NixOS/nixpkgs/commit/bd41e224ee8ee03cb24ed2075fe47823de6916dd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bd41e224ee8ee03cb24ed2075fe47823de6916dd..pull/582153/head))
Merge: [`83d85ef08089410e10963ff18e7db1246e6e2aaf`](https://github.com/NixOS/nixpkgs/commit/83d85ef08089410e10963ff18e7db1246e6e2aaf)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41440281199/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/gyh4d9gqm4lrnf8ijhkm3saq7i66jgm9-golangci-lint-langserver-0.0.12 \
  /nix/store/i18la4xlh0jl8shvw2avwlkk96kppnym-golangci-lint-2.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/anc7mfz7gh4axgw8pd9dav6dc7kckjmx-golangci-lint-langserver-0.0.12 \
  /nix/store/2spn6jk475195y57vwdrwh6jkskiqnf0-golangci-lint-2.14.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/6yy5zif36y40lz3qkxa0hyqrlx6mgjb7-golangci-lint-langserver-0.0.12 \
  /nix/store/bp2wd7m6l0jbkvihqw1vrgapg4f2y9sh-golangci-lint-2.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- golangci-lint
- golangci-lint-langserver

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- golangci-lint
- golangci-lint-langserver

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- golangci-lint
- golangci-lint-langserver
