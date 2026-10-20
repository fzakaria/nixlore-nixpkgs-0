From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aimssh: init at 0.1.1
Date: Tue, 20 Oct 2026 01:19:44 +0000
Message-ID: <454093.c6281070038@nixpkgs.nixlore.dev>
In-Reply-To: <454093@nixpkgs.nixlore.dev>
References: <454093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454093#issuecomment-6281070038
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 454093`
Commit: [`aef195a4a08c313adaa9d3dcaa8d1b50bc03fbe9`](https://github.com/NixOS/nixpkgs/commit/aef195a4a08c313adaa9d3dcaa8d1b50bc03fbe9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aef195a4a08c313adaa9d3dcaa8d1b50bc03fbe9..pull/454093/head))
Merge: [`ef17f914a98191920525b0797d500753ba40f2d0`](https://github.com/NixOS/nixpkgs/commit/ef17f914a98191920525b0797d500753ba40f2d0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39351868060/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1jf1v0da0jlgvaik1a2rjyvydjq32cm2-aimssh-0.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cvd7h65qr0mrsgmklad4xsr9lwcxw3pg-aimssh-0.1.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f73ach5001ckjnxdim8xry56grnjxjv3-aimssh-0.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aimssh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aimssh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- aimssh
