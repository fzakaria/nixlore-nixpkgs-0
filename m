From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.stog: fix darwin build
Date: Sun, 29 Nov 2026 17:26:26 +0000
Message-ID: <595138.c7259692171@nixpkgs.nixlore.dev>
In-Reply-To: <595138@nixpkgs.nixlore.dev>
References: <595138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595138#issuecomment-7259692171
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 595138`
Commit: [`f138a954808ae89beaebde24a5d55eed44ddbfbc`](https://github.com/NixOS/nixpkgs/commit/f138a954808ae89beaebde24a5d55eed44ddbfbc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f138a954808ae89beaebde24a5d55eed44ddbfbc..pull/595138/head))
Merge: [`9b09241e6ec92d73b78962f95bc2018a1e17f6d4`](https://github.com/NixOS/nixpkgs/commit/9b09241e6ec92d73b78962f95bc2018a1e17f6d4)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/46288947045/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/8rasi8ficvgh6scxysylfc73ii5x75l2-ocaml5.5.2-stog_markdown-1.1.0-dev \
  /nix/store/lw95py8q9c8jkwndasbi7r2zlvd4y3xy-ocaml5.5.2-stog-1.1.0 \
  /nix/store/klgxh2gj45pb9813p8yalnsizrvbx6ph-ocaml5.5.2-stog_markdown-1.1.0-doc \
  /nix/store/dx8zrmfsfzi45cyz0dp7yig39c2j1svc-ocaml5.5.2-stog-1.1.0-man \
  /nix/store/y254hc2iyjyvl9w0v8ipzvi8jvsnzj8a-ocaml5.5.2-stog_asy-1.1.0-man \
  /nix/store/1j6sgl1hibpn0p52z6v9cx8sknsdgpfl-ocaml5.5.2-stog_asy-1.1.0 \
  /nix/store/kqfdpqjfc2vnbhnbqgr8a0hl94d3h3w2-ocaml5.5.2-stog_markdown-1.1.0-man \
  /nix/store/vh9vzklmlir11r82mc5ina3rk3v35c73-ocaml5.5.2-stog_markdown-1.1.0 \
  /nix/store/zq2gr5y5rz7cajl7sy6i3gxdq5rwqlkg-ocaml5.5.2-stog-1.1.0-doc \
  /nix/store/b99gxv0qdhs5bqf705pv6kv94c156m6j-ocaml5.5.2-stog_asy-1.1.0-dev \
  /nix/store/q8dn56pfrygnmb3y3b6iz457ndlm4v2i-ocaml5.5.2-stog_asy-1.1.0-doc \
  /nix/store/0kj8jqqvn5i76km7kiaq8gxnzx199gzd-ocaml5.5.2-stog-1.1.0-dev
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- stog (ocamlPackages.stog)
- ocamlPackages.stog_asy (ocamlPackages_latest.stog_asy)
- ocamlPackages.stog_markdown (ocamlPackages_latest.stog_markdown)
