From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-fsharp: 0.3.12-unstable-2026-09-12 -> 0.3.13-unstable-2026-11-27
Date: Tue, 24 Nov 2026 05:30:10 +0000
Message-ID: <592310.c7123007553@nixpkgs.nixlore.dev>
In-Reply-To: <592310@nixpkgs.nixlore.dev>
References: <592310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592310#issuecomment-7123007553
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592310`
Commit: [`9ae38cf2196bfa18b13ea8feb64ce971e8915a39`](https://github.com/NixOS/nixpkgs/commit/9ae38cf2196bfa18b13ea8feb64ce971e8915a39) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ae38cf2196bfa18b13ea8feb64ce971e8915a39..pull/592310/head))
Merge: [`6fb1c452dbf87b71fa0ec555d109eff315d22524`](https://github.com/NixOS/nixpkgs/commit/6fb1c452dbf87b71fa0ec555d109eff315d22524)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45331912610/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/64vpbqjjf0y14xzk8wdxlkms2fb2kcs3-python3.13-tree-sitter-fsharp-0.3.13+unstable20261119-dist \
  /nix/store/2abwlr7rsr4lsfplfy1qmc3m69pyx7gc-tree-sitter-fsharp-0.3.13-unstable-2026-11-19 \
  /nix/store/6r5n12b0214k3mccn21myzmzyyz53nlb-steelix-0-unstable-2026-10-22 \
  /nix/store/m2pxvh0fhwwi96mcx9gsw5h4dzygxfp3-python3.13-tree-sitter-fsharp-0.3.13+unstable20261119 \
  /nix/store/i0yd5j0b0hxk34as2isjrq29zjzl15w4-evil-helix-20250915 \
  /nix/store/9qwzjsmxizprcz15ggiaj7akr7rmr7xh-diffsitter-0.8.4 \
  /nix/store/h8zahmcqin5nbkrmbymb8sgw4fcbk3mi-python3.14-tree-sitter-fsharp-0.3.13+unstable20261119-dist \
  /nix/store/2lbggvfb1rrca990zqplk8yjalqsrsqf-helix-25.07.1 \
  /nix/store/bifknl0dqn0jjifphy34ddghvpjcncxv-python3.14-tree-sitter-fsharp-0.3.13+unstable20261119
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a1qp02gg3nnjzk08r5yh2x5z6g8gvjgg-helix-25.07.1 \
  /nix/store/p9vn0nfnkn0v6k8l3zd87qnnsxkfw49p-python3.14-tree-sitter-fsharp-0.3.13+unstable20261119-dist \
  /nix/store/py25b4an8cpvx91r1s7gx2gls3b62cwl-evil-helix-20250915 \
  /nix/store/5bz25x319rzr90bd8cy2amf2rnnbc9zl-steelix-0-unstable-2026-10-22 \
  /nix/store/3vdg47fw1ih5qgisvwkc3ljv911qhgz9-python3.14-tree-sitter-fsharp-0.3.13+unstable20261119 \
  /nix/store/saiv9wp3n2lk1bifrqdqj0y2r1ncadm8-diffsitter-0.8.4 \
  /nix/store/jngmysddpviqrzhpmrjdavfhfzd05bm4-python3.13-tree-sitter-fsharp-0.3.13+unstable20261119 \
  /nix/store/r4njm0rfgp6848q08g96j97yk016y1qh-python3.13-tree-sitter-fsharp-0.3.13+unstable20261119-dist \
  /nix/store/9jnjipdvmcisw0wrb2i5knsdnywq9xfv-tree-sitter-fsharp-0.3.13-unstable-2026-11-19
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7cdwwcqhd17a3fijpglm42naxb5dfdmp-python3.14-tree-sitter-fsharp-0.3.13+unstable20261119 \
  /nix/store/mbjsgci6a1caw9c1sk4sg9s3xwi4iqld-helix-25.07.1 \
  /nix/store/z7iz6n2vsi9a9jrcql42cl7kcl9lk5v4-steelix-0-unstable-2026-10-22 \
  /nix/store/1d73a3c8s462bwjzsps1p34ynxsrsss8-evil-helix-20250915 \
  /nix/store/0zkbi4220hrqx2zxbrfagfd4wyrvf6rk-python3.13-tree-sitter-fsharp-0.3.13+unstable20261119 \
  /nix/store/8xfw292w78pvb2h120bi7bhma54ks2ba-diffsitter-0.8.4 \
  /nix/store/ykxksp41q2j8865wzpvg6jvby3am4mqv-python3.14-tree-sitter-fsharp-0.3.13+unstable20261119-dist \
  /nix/store/hscfs0yag0vjx1pyg52y48gfq227ia5d-python3.13-tree-sitter-fsharp-0.3.13+unstable20261119-dist \
  /nix/store/zd7swxhr1vwbwbgyj1m4124q9zbdc6rc-tree-sitter-fsharp-0.3.13-unstable-2026-11-19
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- helix
- evil-helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-fsharp
- python314Packages.tree-sitter-grammars.tree-sitter-fsharp
- python313Packages.tree-sitter-grammars.tree-sitter-fsharp

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-fsharp
- python313Packages.tree-sitter-grammars.tree-sitter-fsharp
- python314Packages.tree-sitter-grammars.tree-sitter-fsharp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-fsharp
- python314Packages.tree-sitter-grammars.tree-sitter-fsharp
- steelix
- tree-sitter-grammars.tree-sitter-fsharp
