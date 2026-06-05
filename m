From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waydroid-helper: {0.2.7 -> 0.2.9, bump to fuse3}
Date: Fri, 05 Jun 2026 10:46:52 +0000
Message-ID: <528340.c4630676524@nixpkgs.nixlore.dev>
In-Reply-To: <528340@nixpkgs.nixlore.dev>
References: <528340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528340#issuecomment-4630676524
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will this actually work? waydroid-helper seems to call `fusermount` https://github.com/waydroid-helper/waydroid-helper/blob/ef27e407ef1cd158ae4b03e21a3892c256f4ba23/waydroid_helper/tools/mount_service.py#L77
> 
> but fuse3 provides it as `fusermount3`

yea i was wondering about that... I added myself as maintainer so I get pinged if/when it does break. I can do a trivial find and replace, but i'd rather have it break obviously when someone runs into it tbh. 

I'll make an issue upstream to ask if it's a drop in replacement.
