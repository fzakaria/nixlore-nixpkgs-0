From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.osc: 1.27.2 -> 1.28.0
Date: Fri, 23 Oct 2026 12:34:26 +0000
Message-ID: <551439.c6364985875@nixpkgs.nixlore.dev>
In-Reply-To: <551439@nixpkgs.nixlore.dev>
References: <551439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551439#issuecomment-6364985875
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 551439`
Commit: [`e06bc0200cdf296dac4056211d8ba7681e91ff22`](https://github.com/NixOS/nixpkgs/commit/e06bc0200cdf296dac4056211d8ba7681e91ff22) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e06bc0200cdf296dac4056211d8ba7681e91ff22..pull/551439/head))
Merge: [`68116272c82d60f1fc6b8ed832354cee42323d0d`](https://github.com/NixOS/nixpkgs/commit/68116272c82d60f1fc6b8ed832354cee42323d0d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39953983307/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vnpx3lfqi9hccsvr0b318hbf20nl3akh-python3.13-osc-1.28.0 \
  /nix/store/pypnm1fjl4i29wnys6dwc6qnq6al8dzb-python3.13-osc-1.28.0-dist \
  /nix/store/i5022pdnmbs8019ry23nc1k3hgfmk9cx-python3.14-osc-1.28.0-dist \
  /nix/store/660lbwab6an6sx2r224svbd3k5wpq75s-python3.14-osc-1.28.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rjswmla2xa3wp7lhbwr2c61y31rczbh6-python3.14-osc-1.28.0-dist \
  /nix/store/cl0wjii8zmvz4wa439ijs1mz79566lc5-python3.13-osc-1.28.0 \
  /nix/store/cwla675n7p90kd9y5dxvss4bhqm7159r-python3.14-osc-1.28.0 \
  /nix/store/yaajjyiiykc7y0vhs5i1g3xnw5gqggq5-python3.13-osc-1.28.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bzkna87ppnj51ly2pkyz84d62jb2k52p-python3.14-osc-1.28.0-dist \
  /nix/store/nhcgd8l2qyvhv1nhyzkpdjkhgv578cvs-python3.14-osc-1.28.0 \
  /nix/store/vsly9igcab8gp41gbaly3qvkzcy5m5cv-python3.13-osc-1.28.0 \
  /nix/store/zi5bzf3brrsy5g1g19ak31gg2c95vdqp-python3.13-osc-1.28.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.osc
- python313Packages.osc

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.osc
- python313Packages.osc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.osc
- python314Packages.osc
