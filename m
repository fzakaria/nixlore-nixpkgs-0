From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waydroid-helper: {0.2.7 -> 0.2.9, bump to fuse3}
Date: Fri, 05 Jun 2026 10:40:53 +0000
Message-ID: <528340.r4435590935@nixpkgs.nixlore.dev>
In-Reply-To: <528340@nixpkgs.nixlore.dev>
References: <528340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528340#pullrequestreview-4435590935
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Will this actually work? waydroid-helper seems to call ``fusermount`` https://github.com/waydroid-helper/waydroid-helper/blob/ef27e407ef1cd158ae4b03e21a3892c256f4ba23/waydroid_helper/tools/mount_service.py#L77 

but fuse3 provides it as ``fusermount3``
