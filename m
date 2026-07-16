From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioquake3: fix riscv cross-compilation
Date: Thu, 16 Jul 2026 21:43:51 +0000
Message-ID: <541598.c4996870891@nixpkgs.nixlore.dev>
In-Reply-To: <541598@nixpkgs.nixlore.dev>
References: <541598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541598#issuecomment-4996870891
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

quake3arena* fails because of missing game data files (must be purchased elsewhere)

```
error: builder for '/nix/store/w2h7q82jg7qnp4s3xa6qiiwli2hzvqn1-pak0.pk3.drv' failed with exit code 1;
       last 17 log lines:
       > Quake 3 Arena requires the original pak0.pk3 file, from any legal source of the game.
       >
       > This could be an old CD-ROM you have lying around or you can try to buy the game.
       >
       > To my knowledge the Steam Quake-Collection-Package, is about the last legal way to get it.
       >
       > Please note, there are plenty of versions of this file online like:
       >
       > - https://github.com/nrempel/q3-server/raw/master/baseq3/pak0.pk3
       > - https://archive.org/details/quake-3-arena
       >
       > However, none of these have the blessing of ID-Software and thus do not qualify.
       >
       > Once you download a version or checked your old CD-ROM, locate the pak0.pk3 file
       > inside the baseq3 folder and then run the following command on it:
       >
       > nix-prefetch-url file:///path/to/baseq3/pak0.pk3
       For full logs, run:
            nix log /nix/store/w2h7q82jg7qnp4s3xa6qiiwli2hzvqn1-pak0.pk3.drv
```
