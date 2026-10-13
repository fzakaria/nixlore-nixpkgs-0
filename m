From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-inko: 0.5.1 -> 0.9.0
Date: Tue, 13 Oct 2026 21:02:59 +0000
Message-ID: <573725.c6155143125@nixpkgs.nixlore.dev>
In-Reply-To: <573725@nixpkgs.nixlore.dev>
References: <573725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573725#issuecomment-6155143125
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 573725`
Commit: [`48ea3fa7e4443bc05d5a80197b8822af5f69abf3`](https://github.com/NixOS/nixpkgs/commit/48ea3fa7e4443bc05d5a80197b8822af5f69abf3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/48ea3fa7e4443bc05d5a80197b8822af5f69abf3..pull/573725/head))
Merge: [`f9e07bb5566fdb5a525a3b3914f488f854c0395c`](https://github.com/NixOS/nixpkgs/commit/f9e07bb5566fdb5a525a3b3914f488f854c0395c)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/38465796461/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/qw073pj7i15rmgxdpi2z42swjwy6rjjh-evil-helix-20250915 \
  /nix/store/pz545bi50lz2c5f6mp1f3yfmxzpjb6b2-helix-25.07.1 \
  /nix/store/im2br9d8sw8d7v0hywznk25rz1a75ifm-python3.14-tree-sitter-inko-0.9.0-dist \
  /nix/store/igndi2wba1536n1bwryagqvca2wirhdd-python3.13-tree-sitter-inko-0.9.0-dist \
  /nix/store/0a0j351lswhykj73czgnyzc50s3w6k38-steelix-0-unstable-2026-09-30 \
  /nix/store/d0z3hg3yblpiism2gl846hmqwxv853xy-python3.13-tree-sitter-inko-0.9.0 \
  /nix/store/cnpl9bsgnqk2vrsdq9i2zcixg9gkr5kb-python3.14-tree-sitter-inko-0.9.0 \
  /nix/store/58c46wscq460v70ayw30589lvislwy32-diffsitter-0.8.4 \
  /nix/store/99vzrvkw1cnh388wal9wxx5p4lzv1rz0-tree-sitter-inko-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/6v6308jxdj1r8z2c2yg0w53gg9sncdd8-python3.14-tree-sitter-inko-0.9.0-dist \
  /nix/store/4aafh3rjhvcy85wzv3mgnvnyf8yc0m9j-steelix-0-unstable-2026-09-30 \
  /nix/store/splw76p3kz4hnbi6amhsy7z95hf548w4-diffsitter-0.8.4 \
  /nix/store/1qsdskz6yvdrnmk3a7p65fpzj127kfs9-tree-sitter-inko-0.9.0 \
  /nix/store/rxld3dms7h5ysv6w8cb890dlljdas3gh-evil-helix-20250915 \
  /nix/store/kq146f4fskdmk2jb80p35z7ijxjyz7zj-python3.13-tree-sitter-inko-0.9.0 \
  /nix/store/qqnhfg98q810ln0wkdivwbb27wl1fb9b-helix-25.07.1 \
  /nix/store/4mm9jdv3grwdzn8ahmmf4s5yadkccd5n-python3.14-tree-sitter-inko-0.9.0 \
  /nix/store/7rir5pnwn9spjsfb0wm8ngasds992g43-python3.13-tree-sitter-inko-0.9.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/g4djqqs5wz1wh6snz12rkw76x6j6ymvd-python3.13-tree-sitter-inko-0.9.0 \
  /nix/store/ayzh8b0a3bpk2zqpdsdlf0738mixyxss-helix-25.07.1 \
  /nix/store/i6b4q8q5gbynkf6jsb9qsqv4rr20wkhs-steelix-0-unstable-2026-09-30 \
  /nix/store/p5cgb6k1fz4gssnvs6kr9wyvfys4a9rv-evil-helix-20250915 \
  /nix/store/mg4sfkjmf5glb2caynw5q50grfyqzjnd-tree-sitter-inko-0.9.0 \
  /nix/store/24j4wzyjgzss2812r27dz21mgh3yr4v2-diffsitter-0.8.4 \
  /nix/store/y8ibrcj251n7mg8vvvkjgjm66p64z12s-python3.14-tree-sitter-inko-0.9.0 \
  /nix/store/pyd3wkf1n8ybv9nda10j1dgv5mi4blij-python3.13-tree-sitter-inko-0.9.0-dist \
  /nix/store/y23mhqbwpzrbzq4q8vaf8dbbr0c29avf-python3.14-tree-sitter-inko-0.9.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-inko
- python314Packages.tree-sitter-grammars.tree-sitter-inko
- python313Packages.tree-sitter-grammars.tree-sitter-inko

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- diffsitter
- helix
- evil-helix
- steelix
- tree-sitter-grammars.tree-sitter-inko
- python314Packages.tree-sitter-grammars.tree-sitter-inko
- python313Packages.tree-sitter-grammars.tree-sitter-inko

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-inko
- python314Packages.tree-sitter-grammars.tree-sitter-inko
- steelix
- tree-sitter-grammars.tree-sitter-inko
