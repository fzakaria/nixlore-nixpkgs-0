From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hoomd-blue: 2.3.4 -> 6.0.0, unbreak
Date: Fri, 28 Nov 2025 19:12:23 +0000
Message-ID: <448353.c3590166200@nixpkgs.nixlore.dev>
In-Reply-To: <448353@nixpkgs.nixlore.dev>
References: <448353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448353#issuecomment-3590166200
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448353`
Commit: [`0002334c142753447c733bd6b4ff6156e9fbaea2`](https://github.com/NixOS/nixpkgs/commit/0002334c142753447c733bd6b4ff6156e9fbaea2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0002334c142753447c733bd6b4ff6156e9fbaea2..pull/448353/head))
Merge: [`77a4e9ee59e8251edffbb9b641c4a0464b7e1d0d`](https://github.com/NixOS/nixpkgs/commit/77a4e9ee59e8251edffbb9b641c4a0464b7e1d0d)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19770895128

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-448353-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kadilzwm1jj07m52a2jrghbzrl5nr76b-python3.12-hoomd-blue-6.0.0 \
  /nix/store/y60kgmkxsybmjcpprf3c1ssqap9xk6ja-python3.13-hoomd-blue-6.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-448353-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dajrkwpf5a08yxmmrpa9f50sgp8kxsqj-python3.12-hoomd-blue-6.0.0 \
  /nix/store/bxvcsd69f3vrjy3fig0qcp4p7iq0kvh3-python3.13-hoomd-blue-6.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-448353-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/40fn5w5a2hljlnil5wdpakcrb20hn5wb-python3.12-hoomd-blue-6.0.0 \
  /nix/store/6y40saahhk7gnrzhh5garsy9l5izrm21-python3.13-hoomd-blue-6.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-448353-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3yy7q56z8zgcphl7gq9bg446vxfp583z-python3.12-hoomd-blue-6.0.0 \
  /nix/store/bmy7qhb9lna9vzkvf8n3sj9kv62n7936-python3.13-hoomd-blue-6.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python312Packages.hoomd-blue
- python313Packages.hoomd-blue

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python312Packages.hoomd-blue
- python313Packages.hoomd-blue

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python312Packages.hoomd-blue
- python313Packages.hoomd-blue

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python312Packages.hoomd-blue
- python313Packages.hoomd-blue
