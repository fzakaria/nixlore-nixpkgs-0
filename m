From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-metal: 0.59.1 -> 0.62.2
Date: Sat, 20 Sep 2025 19:31:08 +0000
Message-ID: <444735.c3315191619@nixpkgs.nixlore.dev>
In-Reply-To: <444735@nixpkgs.nixlore.dev>
References: <444735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444735#issuecomment-3315191619
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heres the full output of `nixpkgs-review`:

```
-> Fetching eval results from GitHub actions
-> Successfully fetched rebuilds: no local evaluation needed
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs ba07e04e0605ced512e8ff25fec3ee26353e0dc6:refs/nixpkgs-review/0 19bf6527c52ec9ceb0dff37fd1cfce5f8bb702a3:refs/nixpkgs-review/1
remote: Enumerating objects: 37, done.
remote: Counting objects: 100% (22/22), done.
remote: Compressing objects: 100% (7/7), done.
remote: Total 37 (delta 16), reused 15 (delta 15), pack-reused 15 (from 2)
Unpacking objects: 100% (37/37), 277.10 KiB | 1.65 MiB/s, done.
From https://github.com/NixOS/nixpkgs
   03845ec2f3aa..ba07e04e0605  ba07e04e0605ced512e8ff25fec3ee26353e0dc6 -> refs/nixpkgs-review/0
 + 8dbf73e4522f...19bf6527c52e 19bf6527c52ec9ceb0dff37fd1cfce5f8bb702a3 -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/rherna/.cache/nixpkgs-review/pr-444735/nixpkgs 19bf6527c52ec9ceb0dff37fd1cfce5f8bb702a3
Preparing worktree (detached HEAD 19bf6527c52e)
Updating files: 100% (48987/48987), done.
HEAD is now at 19bf6527c52e Merge 5390157c9cade13aa4297713b8e33da7e371c655 into 2e894638a7716cb1161a1084e04af88d98684855

$ nix build --file /nix/store/6mvxdm9ix0f9g1gpxww1jry78gd5b1zy-nixpkgs-review-3.5.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/rherna/.cache/nixpkgs-review/pr-444735/nixpkgs nixpkgs-overlays=/tmp/tmpj01515ks' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/rherna/.cache/nixpkgs-review/pr-444735/nixpkgs --argstr nixpkgs-config-path /tmp/tmp0tcoc0mm.nix --argstr attrs-path /home/rherna/.cache/nixpkgs-review/pr-444735/attrs.nix
error: hash mismatch in fixed-output derivation '/nix/store/7xbwv9s2smiyhh190kfcfbj6a96sl0b0-sfpi_7.1.0_x86_64.txz.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-eRGNHeKM2T4ZylN4tTghR0vN9F3BY1tfam2puvwVmuM=
error: 1 dependencies of derivation '/nix/store/v8snaj470y293ki5mvidf35xsjsmhvwn-sfpi-7.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qwrqlga0hrlvx5p4l2a437kbflgr7dsx-tt-metal-0.62.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/siqrgryl6cfbi9j5h9zwd0yghadzbmly-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/444735
--------- Report for 'x86_64-linux' ---------
1 package failed to build:
tt-metal

Logs can be found under:
/home/rherna/.cache/nixpkgs-review/pr-444735/logs

error: build log of '/nix/store/qwrqlga0hrlvx5p4l2a437kbflgr7dsx-tt-metal-0.62.2.drv^*' is not available
error: build log of '/nix/store/1hyds24pgpxqqzrqz30mc3kr7vlgk4x9-tt-metal-0.62.2' is not available

$ /nix/store/fs10k6gzikk2vp72in772b9ydks1236l-nix-2.28.5/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/rherna/.cache/nixpkgs-review/pr-444735/nixpkgs --argstr nixpkgs-config-path /tmp/tmp0tcoc0mm.nix --argstr attrs-path /home/rherna/.cache/nixpkgs-review/pr-444735/attrs.nix --nix-path 'nixpkgs=/home/rherna/.cache/nixpkgs-review/pr-444735/nixpkgs nixpkgs-overlays=/tmp/tmpj01515ks' /nix/store/6mvxdm9ix0f9g1gpxww1jry78gd5b1zy-nixpkgs-review-3.5.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix
``
