From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zswap: init module
Date: Sat, 13 Dec 2025 09:45:54 +0000
Message-ID: <470366.c3649163721@nixpkgs.nixlore.dev>
In-Reply-To: <470366@nixpkgs.nixlore.dev>
References: <470366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470366#issuecomment-3649163721
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe more flexible via sysfs interface? E.g.

https://github.com/merrkry/decalratia/blob/03a35e1330d62e3765aa02e51af64ec6b5af3e81/modules/nixos/zswap.nix#L67-L78

Edit: since we have now `boot.kernel.sysfs`, it is more preferred.
