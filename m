From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update treesitter org and org-nvim grammars to maintained fork
Date: Wed, 10 Jun 2026 21:08:51 +0000
Message-ID: <530059.c4674541462@nixpkgs.nixlore.dev>
In-Reply-To: <530059@nixpkgs.nixlore.dev>
References: <530059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530059#issuecomment-4674541462
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`19a7901`](https://github.com/Defelo/nixpkgs-review-gha/commit/19a79016d8320d672b290ee46185540067f241e8))

Command: `nixpkgs-review pr 530059`
Commit: [`dc539dbc08730235f82e48095328e99cf34742da`](https://github.com/NixOS/nixpkgs/commit/dc539dbc08730235f82e48095328e99cf34742da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc539dbc08730235f82e48095328e99cf34742da..pull/530059/head))
Merge: [`3f0fd3e23346a71770e1af1fba76f1d88f1be1b9`](https://github.com/NixOS/nixpkgs/commit/3f0fd3e23346a71770e1af1fba76f1d88f1be1b9)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/27304745961/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/w81lvgx7zs54vp2jb83wavq5d9gw3fca-python3.13-python-tree-sitter-org-2.0.4 \
  /nix/store/yr479faxy7rkp85j6c29v56n2zapidvx-tree-sitter-org-2.0.4 \
  /nix/store/ryq68kbwk9b3g1vqrh5wg4krz7vpxz73-diffsitter-0.8.4 \
  /nix/store/6gap7rjk8hzlcy9i5z8x5ym5pac0vrkp-steelix-0-unstable-2026-05-21 \
  /nix/store/l50z9nikf8rz6nn6vdskzajn8hbjf4gg-evil-helix-20250915 \
  /nix/store/i853sb50radfinqgs1lfplvxv18q4sqf-python3.14-python-tree-sitter-org-2.0.4-dist \
  /nix/store/d91aq8av33ccqg4421gwfz8cbcmwlf85-helix-25.07.1 \
  /nix/store/41m4kd673p7jyr5qc8zqsvnzwniag093-python3.13-python-tree-sitter-org-2.0.4-dist \
  /nix/store/lqf9wcnsgplqgfnd43k157f05l7pvdi1-python3.14-python-tree-sitter-org-2.0.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/h4d52sq96h45s0fvva0rrhlb4sxwjvh5-tree-sitter-org-2.0.4 \
  /nix/store/dfay3dgwv29b4rp1diihv43ax4cznpkg-python3.14-python-tree-sitter-org-2.0.4-dist \
  /nix/store/2mk5wpcwrkzp4a9164m8x3vwcfbfv25a-python3.13-python-tree-sitter-org-2.0.4 \
  /nix/store/zgcq4yhx0cfl1zxlaqr2x71l5lwwc3z4-evil-helix-20250915 \
  /nix/store/g2raadbr14yxwygmk112hnrw2l6gv58m-python3.14-python-tree-sitter-org-2.0.4 \
  /nix/store/g58vsa1rbz29bdlrwbrjhjj8i0nhb4vp-python3.13-python-tree-sitter-org-2.0.4-dist \
  /nix/store/4qyxayx7c97pc339avnm4y8ahw76b1wh-steelix-0-unstable-2026-05-21 \
  /nix/store/1dij3xh3lilfxwqvw0yzizaprsnvdwar-diffsitter-0.8.4 \
  /nix/store/w629bn04svrr8yh8hn3y8mjxp7hdjd6x-helix-25.07.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/8swcrz2bxp0jdphqpa19ndlr8awcdgy1-tree-sitter-org-2.0.4 \
  /nix/store/smwscz87vgj4gkrwc6lbga23jk4aa97y-python3.13-python-tree-sitter-org-2.0.4 \
  /nix/store/8nzjirksd062lq0cmy76gm9ncyr46nmg-helix-25.07.1 \
  /nix/store/sjkxg9axppv54w21598iladinyvmiiys-python3.14-python-tree-sitter-org-2.0.4-dist \
  /nix/store/d28lbxxblylg3ijppl9nzin2iyqykivc-python3.14-python-tree-sitter-org-2.0.4 \
  /nix/store/9rwlnxxwv0gpsrzwvdvrms1fm24gw6cz-evil-helix-20250915 \
  /nix/store/xqvbr2qqaxdibzx01y1xcczpgiyydpnz-steelix-0-unstable-2026-05-21 \
  /nix/store/sizrfybhphpp073c851sjw2x3vfbg2ak-python3.13-python-tree-sitter-org-2.0.4-dist \
  /nix/store/3yw03lhby0a6fhrh3q7254i012960y6v-diffsitter-0.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/g7inr5hb3g7bhhq2bp23brgdjzfgr4gf-helix-25.07.1 \
  /nix/store/ajhbps1r38dxnz8fqfpdg8jsbzh04gsz-steelix-0-unstable-2026-05-21 \
  /nix/store/nd2y2mj50nf3wm9249il0niy3kkmpp4m-evil-helix-20250915 \
  /nix/store/sr092lszcg6hj9j7iygwi79hsbn4qph7-python3.13-python-tree-sitter-org-2.0.4-dist \
  /nix/store/m297wxx10csl96mxy0719vmh1f232y4v-python3.14-python-tree-sitter-org-2.0.4-dist \
  /nix/store/8l8pikycsvr07hwh4g6kn59i8czznw0w-diffsitter-0.8.4 \
  /nix/store/9zf1b20pyjwciaciq3i64wqbjx4bqia8-python3.14-python-tree-sitter-org-2.0.4 \
  /nix/store/8fx8w3wp1fvbjq645nqgjqsq4i7viz3s-tree-sitter-org-2.0.4 \
  /nix/store/vxskvfsyi4xmkc2p8kh7icb3cn6xjvad-python3.13-python-tree-sitter-org-2.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-org
- python314Packages.tree-sitter-grammars.tree-sitter-org
- steelix
- tree-sitter-grammars.tree-sitter-org

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-org
- python314Packages.tree-sitter-grammars.tree-sitter-org
- steelix
- tree-sitter-grammars.tree-sitter-org

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-org
- python314Packages.tree-sitter-grammars.tree-sitter-org
- steelix
- tree-sitter-grammars.tree-sitter-org

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-org
- python314Packages.tree-sitter-grammars.tree-sitter-org
- steelix
- tree-sitter-grammars.tree-sitter-org
