From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hadoop: 3.4.1 -> 3.4.2, use jdk21
Date: Sun, 14 Sep 2025 06:13:11 +0000
Message-ID: <442660.c3289255876@nixpkgs.nixlore.dev>
In-Reply-To: <442660@nixpkgs.nixlore.dev>
References: <442660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442660#issuecomment-3289255876
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
--------- Impacted packages on 'x86_64-linux' ---------
8 packages updated:
hadoop (3.4.1 → 3.4.2) pig python3.12-dask-yarn python3.12-skein python3.13-dask-yarn python3.13-skein spark spark


$ nix build --file /nix/store/bngr2fmvjxcpqxfx281qlr1wlv7684sf-nixpkgs-review-3.4.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/illustris/.cache/nixpkgs-review/pr-442660/nixpkgs nixpkgs-overlays=/tmp/nix-shell-1220673-0/tmpdvmdgqe5' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/illustris/.cache/nixpkgs-review/pr-442660/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-1220673-0/tmpre_cje29.nix --argstr attrs-path /home/illustris/.cache/nixpkgs-review/pr-442660/attrs.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/442660
--------- Report for 'x86_64-linux' ---------
12 packages built:
hadoop pig python312Packages.dask-yarn python312Packages.dask-yarn.dist python312Packages.skein python312Packages.skein.dist python313Packages.dask-yarn python313Packages.dask-yarn.dist python313Packages.skein python313Packages.skein.dist spark spark_3_4

Logs can be found under:
/home/illustris/.cache/nixpkgs-review/pr-442660/logs


$ /nix/store/xhpxj9p5r2prf3y4gxvf3z0gqf3h2mk4-nix-2.28.4/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/illustris/.cache/nixpkgs-review/pr-442660/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-1220673-0/tmpre_cje29.nix --argstr attrs-path /home/illustris/.cache/nixpkgs-review/pr-442660/attrs.nix --nix-path 'nixpkgs=/home/illustris/.cache/nixpkgs-review/pr-442660/nixpkgs nixpkgs-overlays=/tmp/nix-shell-1220673-0/tmpdvmdgqe5' /nix/store/bngr2fmvjxcpqxfx281qlr1wlv7684sf-nixpkgs-review-3.4.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-442660]$ nix build ./nixpkgs#nixosTests.hadoop.all
warning: Git tree '/home/illustris/.cache/nixpkgs-review/pr-442660/nixpkgs' is dirty

[nix-shell:~/.cache/nixpkgs-review/pr-442660]$ echo $?
0
```
