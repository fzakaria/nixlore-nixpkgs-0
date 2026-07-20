From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: remove fuse
Date: Mon, 20 Jul 2026 09:54:47 +0000
Message-ID: <542244.r4733868505@nixpkgs.nixlore.dev>
In-Reply-To: <542244@nixpkgs.nixlore.dev>
References: <542244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542244#pullrequestreview-4733868505
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

https://github.com/PlakarKorp/plakar/blob/7c63f6b9ff376f02bc9a17abcdb3d2328ea20012/subcommands/mount/fuse/fuse.go#L75
https://github.com/anacrolix/fuse/blob/9b743fba10ace56c49354230287b69310009d3a7/unmount_linux.go#L10

It still tries to use `fusermount`. Have a look at how https://github.com/NixOS/nixpkgs/pull/527732 fixed it
