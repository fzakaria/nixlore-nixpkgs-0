From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exoscale-cli: 1.104.1 -> 1.106.0
Date: Fri, 27 Nov 2026 05:23:27 +0000
Message-ID: <593571.c7210594494@nixpkgs.nixlore.dev>
In-Reply-To: <593571@nixpkgs.nixlore.dev>
References: <593571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593571#issuecomment-7210594494
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593571`
Commit: [`8304807560de9aa0f386cf2f422ab3c02ec081e4`](https://github.com/NixOS/nixpkgs/commit/8304807560de9aa0f386cf2f422ab3c02ec081e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8304807560de9aa0f386cf2f422ab3c02ec081e4..pull/593571/head))
Merge: [`410733b78f66454dc46f9152a8135a98852e0eb4`](https://github.com/NixOS/nixpkgs/commit/410733b78f66454dc46f9152a8135a98852e0eb4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45944879534/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g75mkyd6d6gn3ldipfiqnmgd0jyi3364-exoscale-cli-1.105.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g5hl7m215ij6997grwykjf9f6kkn6gh9-exoscale-cli-1.105.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- exoscale-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- exoscale-cli

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- exoscale-cli
