From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waydroid-helper: {0.2.7 -> 0.2.9, bump to fuse3}
Date: Fri, 05 Jun 2026 10:59:38 +0000
Message-ID: <528340.c4630792221@nixpkgs.nixlore.dev>
In-Reply-To: <528340@nixpkgs.nixlore.dev>
References: <528340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528340#issuecomment-4630792221
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like it might be best to apply a patch for now that would just replace `fusermount` -> `fusermount3`
That project is new enough i really doubt it ever supported fuse2

Looking up the package on aur its using fuse3 as well  ¯\_ (ツ)_/¯  (Im guessing they provide some kind of compatibility symlink?)

https://aur.archlinux.org/packages/waydroid-helper
https://aur.archlinux.org/packages/bindfs
