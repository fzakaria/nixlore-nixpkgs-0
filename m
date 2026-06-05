From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waydroid-helper: {0.2.7 -> 0.2.9, bump to fuse3}
Date: Fri, 05 Jun 2026 11:26:42 +0000
Message-ID: <528340.c4631129249@nixpkgs.nixlore.dev>
In-Reply-To: <528340@nixpkgs.nixlore.dev>
References: <528340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528340#issuecomment-4631129249
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Wait but where does the ``fusermount`` binary come from then? fuse3 package only provides ``fusermount3``. As i understand it needs to be patched on NixOS. waydroid-helper doesn't directly depend on fuse2 since it adjusts the flags depending on version, but apart from that it still calls ``fusermount``.  Sorry if i understood wrong.~

~https://github.com/waydroid-helper/waydroid-helper/blob/ef27e407ef1cd158ae4b03e21a3892c256f4ba23/waydroid_helper/shared_folder.py#L200~

https://github.com/waydroid-helper/waydroid-helper/issues/121#issuecomment-4631497994
