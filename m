From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-pkl: 0.21.0-unstable-2026-09-25 -> 0.21.0-unstable-2026-10-01
Date: Fri, 09 Oct 2026 10:59:15 +0000
Message-ID: <571309.c6079534635@nixpkgs.nixlore.dev>
In-Reply-To: <571309@nixpkgs.nixlore.dev>
References: <571309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571309#issuecomment-6079534635
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8d5c5bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/8d5c5bd327a182770c4c97f91d7e5c36455803d4))

Command: `nixpkgs-review pr 571309`
Commit: [`5a2eb7d3825f0cc3f3eb947c6179cbd5de8e4607`](https://github.com/NixOS/nixpkgs/commit/5a2eb7d3825f0cc3f3eb947c6179cbd5de8e4607) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a2eb7d3825f0cc3f3eb947c6179cbd5de8e4607..pull/571309/head))
Merge: [`218fec6bc7f47c1858f8e2d594712cf7e61cd328`](https://github.com/NixOS/nixpkgs/commit/218fec6bc7f47c1858f8e2d594712cf7e61cd328)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/37919583163/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/4dsvp3qh9r0jhil5qrxdl3ym3gs46k6m-tree-sitter-pkl-0.21.0-unstable-2026-10-01 \
  /nix/store/iw88imvvz1y69h9y7yd1d39harkqc0na-evil-helix-20250915 \
  /nix/store/gm20fyffdbys4rcm0iks9aasm8dfskji-helix-25.07.1 \
  /nix/store/0cq5s3j9h18vvpvd53kijlnswgl96fla-python3.14-tree-sitter-pkl-0.21.0+unstable20261001-dist \
  /nix/store/mipf0q1420wih55hc5abrvkmlq51cgn0-python3.13-tree-sitter-pkl-0.21.0+unstable20261001 \
  /nix/store/wvh6nff9sai452k30l4rjg3nl510ax2f-python3.13-tree-sitter-pkl-0.21.0+unstable20261001-dist \
  /nix/store/wyn91njrnqj39cxi2rcm9c8qsi7bkyix-steelix-0-unstable-2026-09-26 \
  /nix/store/mckbcp9jiz2y4az08v5794vhfmdwjbaw-diffsitter-0.8.4 \
  /nix/store/a4k82bd283wzsg99wj6cj29zslbzjc1w-python3.14-tree-sitter-pkl-0.21.0+unstable20261001
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/ad4wa75j6mm1g01za0sfhbanialkxpg2-tree-sitter-pkl-0.21.0-unstable-2026-10-01 \
  /nix/store/f46989qizcd05drdhw8kzxxf3b7ihaz2-python3.13-tree-sitter-pkl-0.21.0+unstable20261001 \
  /nix/store/52vm12mrilh6za166vmb1fdnr31q6xbj-python3.14-tree-sitter-pkl-0.21.0+unstable20261001-dist \
  /nix/store/5yy4j1zrhsrqpqq9162fas40nd4f1n27-python3.13-tree-sitter-pkl-0.21.0+unstable20261001-dist \
  /nix/store/9ha77by7vnf8f0gbhbndd9lpd5yiyl7x-steelix-0-unstable-2026-09-26 \
  /nix/store/rzibv7wh2ia7j7nbfhhmq728akifj0a0-diffsitter-0.8.4 \
  /nix/store/x3z1h60bgqqh1q62gl94my4cilzxrddf-evil-helix-20250915 \
  /nix/store/f0nfmbz1hni8zrnygbw193894zbm6ff5-helix-25.07.1 \
  /nix/store/a5nc03d6mr6a0xkba50mwmrn19m8h7kl-python3.14-tree-sitter-pkl-0.21.0+unstable20261001
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/l69kamwhpg66m10blmpc548nkbq3vhbr-helix-25.07.1 \
  /nix/store/cfsd21y8ic8yxxv1yqa8x0myfnqmswvi-tree-sitter-pkl-0.21.0-unstable-2026-10-01 \
  /nix/store/7wakkil5a3jpfmnb1377hiwlixlwnbdf-steelix-0-unstable-2026-09-26 \
  /nix/store/id2481x9y1pgdzmh1rfyr6v3hbnbmd14-evil-helix-20250915 \
  /nix/store/l36vjk0iw2xy6pay6xmlkvnlj65jn3ab-python3.13-tree-sitter-pkl-0.21.0+unstable20261001 \
  /nix/store/p936pym5cry89z7yhyzc2y8lprhgdzar-diffsitter-0.8.4 \
  /nix/store/7ywfanqabln60jbppjvb0r01kzz67sgi-python3.13-tree-sitter-pkl-0.21.0+unstable20261001-dist \
  /nix/store/k0sswp5asxxrs96bmc824qjdr4cp6blw-python3.14-tree-sitter-pkl-0.21.0+unstable20261001 \
  /nix/store/9ndg2zbmzw5jxawcp8mcffsqk2gm9xy1-python3.14-tree-sitter-pkl-0.21.0+unstable20261001-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-pkl
- python314Packages.tree-sitter-grammars.tree-sitter-pkl
- python313Packages.tree-sitter-grammars.tree-sitter-pkl

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-pkl
- python314Packages.tree-sitter-grammars.tree-sitter-pkl
- python313Packages.tree-sitter-grammars.tree-sitter-pkl

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-pkl
- python314Packages.tree-sitter-grammars.tree-sitter-pkl
- steelix
- tree-sitter-grammars.tree-sitter-pkl
