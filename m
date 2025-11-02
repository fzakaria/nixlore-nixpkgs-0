From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] immich: 2.0.1 -> 2.1.0
Date: Sun, 02 Nov 2025 13:08:30 +0000
Message-ID: <452385.c3477950074@nixpkgs.nixlore.dev>
In-Reply-To: <452385@nixpkgs.nixlore.dev>
References: <452385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452385#issuecomment-3477950074
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the actual error (for some reason doesn't show up on `nix log`):
```
 ../common.h:20:2: error: #error "libvips version 8.17.2+ is required - please see https://sharp.pixelplumbing.com/install"
│    20 | #error "libvips version 8.17.2+ is required - please see https://sharp.pixelplumbing.com/install"
│       |  ^~~~~
│ make: *** [sharp-linux-x64.target.mk:145: Release/obj.target/sharp-linux-x64/common.o] Error 1
│ make: Leaving directory '/tmp/immich/node_modules/.pnpm/sharp@0.34.4/node_modules/sharp/src/build'
```

I'll make a PR to fix this
