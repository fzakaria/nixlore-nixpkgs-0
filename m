From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parlance: init at 0-unstable-2025-11-09
Date: Tue, 20 Oct 2026 08:24:31 +0000
Message-ID: <458687.c6286731608@nixpkgs.nixlore.dev>
In-Reply-To: <458687@nixpkgs.nixlore.dev>
References: <458687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458687#issuecomment-6286731608
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 458687`
Commit: [`2bd9e384aa6856463e5e9f14ed72e7a96cbbbcc8`](https://github.com/NixOS/nixpkgs/commit/2bd9e384aa6856463e5e9f14ed72e7a96cbbbcc8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2bd9e384aa6856463e5e9f14ed72e7a96cbbbcc8..pull/458687/head))
Merge: [`172159243b5ea058ff18de1ca0e3750f3f3fee61`](https://github.com/NixOS/nixpkgs/commit/172159243b5ea058ff18de1ca0e3750f3f3fee61)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39387872895/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pkadfi2k7dfr0gypgl4fj6w76jq0259m-parlance-0-unstable-2025-11-09
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bf76zzcvd5j4j3rbqkvkkggm3lspjvxn-parlance-0-unstable-2025-11-09
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gk1w75naydq90cw3agan0l9hvldiji4k-parlance-0-unstable-2025-11-09
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- parlance

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- parlance

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- parlance
