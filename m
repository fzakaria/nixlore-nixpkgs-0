From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lzallright: 0.2.6 -> 0.3.0
Date: Tue, 20 Oct 2026 08:00:35 +0000
Message-ID: <574162.c6286303406@nixpkgs.nixlore.dev>
In-Reply-To: <574162@nixpkgs.nixlore.dev>
References: <574162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574162#issuecomment-6286303406
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574162`
Commit: [`dd111942b7458f025ec1343db3b3cfd9db10c959`](https://github.com/NixOS/nixpkgs/commit/dd111942b7458f025ec1343db3b3cfd9db10c959) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dd111942b7458f025ec1343db3b3cfd9db10c959..pull/574162/head))
Merge: [`fcc46c6b42b1a16ddeeade3102aaac5f698c52d4`](https://github.com/NixOS/nixpkgs/commit/fcc46c6b42b1a16ddeeade3102aaac5f698c52d4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39386149773/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m68crk5jsnaxh4s3p7la90qgvb35fhvf-python3.14-lzallright-0.3.0-dist \
  /nix/store/mp7qr79ahj7qdixgpawpjzcwxncmn130-python3.14-lzallright-0.3.0 \
  /nix/store/dghl0f0yg0n4ax995z32j1llvxn3i7p0-python3.13-lzallright-0.3.0-dist \
  /nix/store/l7vr9vs5xc412c19ph0kr5kz4s4fdnj6-python3.13-lzallright-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z310vaql2bs9zhrbh9dxnciky2r05rfv-python3.13-lzallright-0.3.0-dist \
  /nix/store/510q55hm5v5nqda94r1la66883qyf3ws-python3.14-lzallright-0.3.0-dist \
  /nix/store/29y52qpy4dqx7g8bq4q3l2xmhr83c6aq-python3.13-lzallright-0.3.0 \
  /nix/store/9kgln44zhschxd0c634qscwzz0hz3why-python3.14-lzallright-0.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fh97k7dvbfmiq6phvw04mf5xz6wj003f-python3.13-lzallright-0.3.0 \
  /nix/store/jxmsdiba6cfz65lwxgnmd5qi3kfkva0n-python3.14-lzallright-0.3.0-dist \
  /nix/store/q9di69h6zs9ac6ba7iysvvkigacjdj7l-python3.13-lzallright-0.3.0-dist \
  /nix/store/2rvr52q0sn6jf4m8k5v85hp4xqjdlccz-python3.14-lzallright-0.3.0
```
---
### `x86_64-linux`

  :x: 5 packages failed to build:

- jefferson
- ubi_reader
- binwalk
- ghidra-extensions.ghidraninja-ghidra-scripts
- unblob

  :white_check_mark: 2 packages built:

- python313Packages.lzallright
- python314Packages.lzallright

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- jefferson
- ubi_reader
- binwalk
- ghidra-extensions.ghidraninja-ghidra-scripts
- unblob

  :white_check_mark: 2 packages built:

- python313Packages.lzallright
- python314Packages.lzallright

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- binwalk
- ghidra-extensions.ghidraninja-ghidra-scripts
- jefferson
- ubi_reader
- unblob

  :white_check_mark: 2 packages built:

- python313Packages.lzallright
- python314Packages.lzallright
