From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.grumphp: 2.25.0 -> 2.26.0
Date: Sun, 25 Oct 2026 09:13:27 +0000
Message-ID: <578203.c6395809057@nixpkgs.nixlore.dev>
In-Reply-To: <578203@nixpkgs.nixlore.dev>
References: <578203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578203#issuecomment-6395809057
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578203`
Commit: [`714f1c4229b3b2ec7b13c150cb71427ef3e55ec9`](https://github.com/NixOS/nixpkgs/commit/714f1c4229b3b2ec7b13c150cb71427ef3e55ec9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/714f1c4229b3b2ec7b13c150cb71427ef3e55ec9..pull/578203/head))
Merge: [`7471bb9c41aea1e92517d51686aee9d62522bd1a`](https://github.com/NixOS/nixpkgs/commit/7471bb9c41aea1e92517d51686aee9d62522bd1a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40178874876/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8xjsjy4pl5mnh2z1qs7w9i0xrardsrqc-grumphp-2.26.0 \
  /nix/store/5kn2xzjcmpl4lpl35pyzbfca6kn8rd6w-grumphp-2.26.0 \
  /nix/store/1xalvvm8sk75q0r5chjhg1w4rdhcgjq9-grumphp-2.26.0 \
  /nix/store/2a52i38fq4xyl19cj82r1r5r4kn1z8ja-grumphp-2.26.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4jyj2k9dl4vmq9kl2nq1aklmk36n59ny-grumphp-2.26.0 \
  /nix/store/w5idjzzk2ij3m1nmqs4hn9hmpx4i533w-grumphp-2.26.0 \
  /nix/store/y2ln1ip2mxx7322ql52jrgd9ahf8k55a-grumphp-2.26.0 \
  /nix/store/77ax9pszfgwh2056r8drs2qckspfgw01-grumphp-2.26.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b8sdvrqmj7fkp0vms6vm6brwj32m84p0-grumphp-2.26.0 \
  /nix/store/gd4v7gs5fx1cl0q57qlzs9srfp1i8mqp-grumphp-2.26.0 \
  /nix/store/4k4fq02r1ph3b4z7n08yni0x73yvb5cr-grumphp-2.26.0 \
  /nix/store/4g8qjn6gnjyg5kmywf6n7xp3ziyw3g6i-grumphp-2.26.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- php84Packages.grumphp
- phpPackages.grumphp (php85Packages.grumphp)
- php86Packages.grumphp
- php83Packages.grumphp

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- php83Packages.grumphp
- php86Packages.grumphp
- phpPackages.grumphp (php85Packages.grumphp)
- php84Packages.grumphp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- php83Packages.grumphp
- php84Packages.grumphp
- phpPackages.grumphp (php85Packages.grumphp)
- php86Packages.grumphp
