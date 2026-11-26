From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-tql: 1.2.1 -> 1.5.2
Date: Thu, 26 Nov 2026 04:05:54 +0000
Message-ID: <592801.c7182291377@nixpkgs.nixlore.dev>
In-Reply-To: <592801@nixpkgs.nixlore.dev>
References: <592801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592801#issuecomment-7182291377
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592801`
Commit: [`4a28e37ef8773c21532ecacb86445171b6987fdd`](https://github.com/NixOS/nixpkgs/commit/4a28e37ef8773c21532ecacb86445171b6987fdd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4a28e37ef8773c21532ecacb86445171b6987fdd..pull/592801/head))
Merge: [`cf7feadfc0a04642aa8fe4b846caab27c5df19e9`](https://github.com/NixOS/nixpkgs/commit/cf7feadfc0a04642aa8fe4b846caab27c5df19e9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45752317629/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p672icp1f52b616bcc6ls03zz85csjc4-python3.13-tree-sitter-tql-1.5.1-dist \
  /nix/store/qy0hbj6c345isbfgrb3yrdg1ph9xxqz4-tree-sitter-tql-1.5.1 \
  /nix/store/91a8ayfqvzzwhi1f3r9991698m2x6zbk-steelix-0-unstable-2026-10-22 \
  /nix/store/ca20xqb9cn98mxyzvvz6wag5i3n3xs0l-diffsitter-0.8.4 \
  /nix/store/g2g1kr184wqmp2nwrzpc7i3bwnlrr5f9-python3.14-tree-sitter-tql-1.5.1-dist \
  /nix/store/vysnmc2xcf4vaa8sk5nf2q8qanpg37a8-python3.13-tree-sitter-tql-1.5.1 \
  /nix/store/0bq4pd6y5cfxninvkvlifv7aqbw6qc5i-python3.14-tree-sitter-tql-1.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aad2hivh00yqzdak9c1gd6bsapy1zz8r-python3.13-tree-sitter-tql-1.5.1-dist \
  /nix/store/3cf39fj38w7jzsc990qrq2hf72r2l1l5-python3.14-tree-sitter-tql-1.5.1-dist \
  /nix/store/8hgb3dk1n480cc1f71mv6ghzf55c3zzz-tree-sitter-tql-1.5.1 \
  /nix/store/hkl237x1qc3z8g54sqav05zzvzgrdpm1-steelix-0-unstable-2026-10-22 \
  /nix/store/nmm77sjx2g1sxb6azcms0s8w3ag4q5ql-diffsitter-0.8.4 \
  /nix/store/qr62bb8145y1spda393zsmbprsdcq1bm-python3.13-tree-sitter-tql-1.5.1 \
  /nix/store/6i16ziqk23lji06r8bxjh1ff5i32lscg-python3.14-tree-sitter-tql-1.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3sivqwk00df40jc8nqgcn67hr4d0m521-tree-sitter-tql-1.5.1 \
  /nix/store/8slhbp00vwxhjc1rymg75d4dv2v1y8jj-python3.13-tree-sitter-tql-1.5.1 \
  /nix/store/r2wwwjwf7sq6qy9bfyrnnxk76z8r76qk-steelix-0-unstable-2026-10-22 \
  /nix/store/4rsiwg59x12vbzyppnxnh4bc63dfjnqs-diffsitter-0.8.4 \
  /nix/store/xd6dlh50hxzkyp5fkqam72y1g4jlav6i-python3.14-tree-sitter-tql-1.5.1 \
  /nix/store/9g3s2spy94l1wd44m5vl80aw82h6hdxs-python3.13-tree-sitter-tql-1.5.1-dist \
  /nix/store/434hz7h2c74s5kp2i6qrndcrlmwfjm05-python3.14-tree-sitter-tql-1.5.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-tql
- python314Packages.tree-sitter-grammars.tree-sitter-tql
- python313Packages.tree-sitter-grammars.tree-sitter-tql

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-tql
- python313Packages.tree-sitter-grammars.tree-sitter-tql
- python314Packages.tree-sitter-grammars.tree-sitter-tql

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-tql
- python314Packages.tree-sitter-grammars.tree-sitter-tql
- steelix
- tree-sitter-grammars.tree-sitter-tql
