From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kamal-proxy: 0.10.2 -> 0.10.3
Date: Thu, 26 Nov 2026 03:54:38 +0000
Message-ID: <592839.c7182128747@nixpkgs.nixlore.dev>
In-Reply-To: <592839@nixpkgs.nixlore.dev>
References: <592839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592839#issuecomment-7182128747
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592839`
Commit: [`b17110bf9dae929bd04b40f5af72bff06d527b22`](https://github.com/NixOS/nixpkgs/commit/b17110bf9dae929bd04b40f5af72bff06d527b22) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b17110bf9dae929bd04b40f5af72bff06d527b22..pull/592839/head))
Merge: [`e108428e4a41182eff08475466a30085e7d8ab14`](https://github.com/NixOS/nixpkgs/commit/e108428e4a41182eff08475466a30085e7d8ab14)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45750463995/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h1i35rq5mf4vr5gka63hzhv5h5n2g1yh-kamal-proxy-0.10.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7ka6z54dcdfc45055ncw9gx06bvkr49p-kamal-proxy-0.10.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0q1nf1cphvsjf48h508r0y6m5gmygvr4-kamal-proxy-0.10.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kamal-proxy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kamal-proxy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kamal-proxy
