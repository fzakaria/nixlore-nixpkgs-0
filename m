From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ts-warp: 1.5.11 -> 1.5.12
Date: Fri, 23 Oct 2026 01:06:58 +0000
Message-ID: <560921.c6354909034@nixpkgs.nixlore.dev>
In-Reply-To: <560921@nixpkgs.nixlore.dev>
References: <560921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560921#issuecomment-6354909034
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 560921`
Commit: [`333ae3686e3a8f34f820269b1618a1c4c25d3fca`](https://github.com/NixOS/nixpkgs/commit/333ae3686e3a8f34f820269b1618a1c4c25d3fca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/333ae3686e3a8f34f820269b1618a1c4c25d3fca..pull/560921/head))
Merge: [`03a54a025bf0a08506349dcdac45574bbb52fd29`](https://github.com/NixOS/nixpkgs/commit/03a54a025bf0a08506349dcdac45574bbb52fd29)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39881494407/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b06325bc095gg4sq4w1ki2a6wqp34lbh-ts-warp-1.5.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/33vfnhcs1pycc821pshbw56a7m8nfpd5-ts-warp-1.5.12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ts-warp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ts-warp

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ts-warp
