From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-swift: 0.7.3 -> 0.7.4
Date: Wed, 07 Oct 2026 09:17:41 +0000
Message-ID: <571144.c6034875075@nixpkgs.nixlore.dev>
In-Reply-To: <571144@nixpkgs.nixlore.dev>
References: <571144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571144#issuecomment-6034875075
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 571144`
Commit: [`aa58b6e5ef8ee845ddc83009664b437d69e849ec`](https://github.com/NixOS/nixpkgs/commit/aa58b6e5ef8ee845ddc83009664b437d69e849ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aa58b6e5ef8ee845ddc83009664b437d69e849ec..pull/571144/head))
Merge: [`3bda1b05eff5531f12affa558767b987b3afdf1e`](https://github.com/NixOS/nixpkgs/commit/3bda1b05eff5531f12affa558767b987b3afdf1e)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/37597962008/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/35gakwvc3akwnxyawxd5bl508pfr54d9-python3.13-tree-sitter-swift-0.7.4-dist \
  /nix/store/kss6wqqihn8ps55fj0qxf9a4mgwmzql1-evil-helix-20250915 \
  /nix/store/2a8ag4mbir4n2r48fliksjzm1vbp1yid-helix-25.07.1 \
  /nix/store/w8a2fa2r2cyghb9zk33z6l2k0gcpxgxi-graphify-0.9.74-dist \
  /nix/store/l5gbfg1sgh9aiw2dc9iwy257ii472hwm-graphify-0.9.74 \
  /nix/store/dxf90w4j16w0j28pdsiy423kw30nh02l-python3.13-tree-sitter-swift-0.7.4 \
  /nix/store/azzj74127hwrzgfgs3dmhlzhav9mfjk2-python3.14-tree-sitter-swift-0.7.4-dist \
  /nix/store/j9x8l1s22snlvzy8dsrv7lip1471ws9a-steelix-0-unstable-2026-09-26 \
  /nix/store/5v8bn8b979zmbdiwqn6vwii9hn2f6f4h-tree-sitter-swift-0.7.4 \
  /nix/store/8m5y3ycz7c7gwy5bamw14f46gkkxwwxg-diffsitter-0.8.4 \
  /nix/store/i9d469v71h7pzba4bwhjadwyzsxhx8id-python3.14-tree-sitter-swift-0.7.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/cr0lnfp5y05z9vpifygysq0ikqakzsbr-python3.13-tree-sitter-swift-0.7.4-dist \
  /nix/store/1cg9975mnhpvkjqkam6brhn9v37m45ys-python3.14-tree-sitter-swift-0.7.4 \
  /nix/store/rz62ggzl7j3yb7n44gspz8c0djbf0glv-graphify-0.9.74 \
  /nix/store/lv9vhh5wf1wcxcf8pap49rz1vq1r695s-python3.14-tree-sitter-swift-0.7.4-dist \
  /nix/store/bfcw5hz9x1nq4f0ij5pbz09dagja3m1f-steelix-0-unstable-2026-09-26 \
  /nix/store/yl461pcf84sd0b8liyx58n1mh0hia32b-diffsitter-0.8.4 \
  /nix/store/7azjc1bgrbzyqwvszr15dpj0i9l5cxli-evil-helix-20250915 \
  /nix/store/b406mwhdikqpgyx9ffwdxfr8w1w4lf00-helix-25.07.1 \
  /nix/store/hm80ji1n8sv2igzrbyl70k0fzgmzxbam-tree-sitter-swift-0.7.4 \
  /nix/store/rgbasqca5hh82g06nhavmq3608cqnzz7-graphify-0.9.74-dist \
  /nix/store/kc1ccpcp31kjx3pz8z2dm03dicgn6ihp-python3.13-tree-sitter-swift-0.7.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/y8p59yym42jfg8993v6j16lszmds7n3g-helix-25.07.1 \
  /nix/store/0bzm4hc81abrf4xin45290fk5jzhffk1-steelix-0-unstable-2026-09-26 \
  /nix/store/qahwv84szh2wr28aisrkxaz06c9d7wgb-evil-helix-20250915 \
  /nix/store/1mip73hbsdylqpmfi00s0q8flpv79zz9-graphify-0.9.74-dist \
  /nix/store/51qmhprj6mc55gzmgcmd50fgw6gfkpz9-diffsitter-0.8.4 \
  /nix/store/5cz68mgrdcjfdklyxr9mw4nr3bsnq2zv-python3.14-tree-sitter-swift-0.7.4 \
  /nix/store/n4qasw41nwc4d0ldgq9plkv1npya5br6-python3.14-tree-sitter-swift-0.7.4-dist \
  /nix/store/gll9kq60ma572cpzj36fsqq5c085l236-python3.13-tree-sitter-swift-0.7.4 \
  /nix/store/prmczw4fsqran6d9gh8123yr3qgp75gh-tree-sitter-swift-0.7.4 \
  /nix/store/440d16zmpr65li9jnzrzw7rqmhq08ggb-graphify-0.9.74 \
  /nix/store/4x5gnar2bjcz8q39b7v93h7k0cah0wpa-python3.13-tree-sitter-swift-0.7.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- evil-helix
- helix
- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-swift
- python314Packages.tree-sitter-grammars.tree-sitter-swift
- tree-sitter-grammars.tree-sitter-swift
- steelix
- graphify

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- evil-helix
- helix
- diffsitter
- python314Packages.tree-sitter-grammars.tree-sitter-swift
- graphify
- tree-sitter-grammars.tree-sitter-swift
- python313Packages.tree-sitter-grammars.tree-sitter-swift
- steelix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- diffsitter
- evil-helix
- graphify
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-swift
- python314Packages.tree-sitter-grammars.tree-sitter-swift
- steelix
- tree-sitter-grammars.tree-sitter-swift
