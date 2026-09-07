From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ultimate-oldschool-pc-font-pack: use installFonts
Date: Mon, 07 Sep 2026 22:56:58 +0000
Message-ID: <561061.r5135642403@nixpkgs.nixlore.dev>
In-Reply-To: <561061@nixpkgs.nixlore.dev>
References: <561061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561061#pullrequestreview-5135642403
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I diffed the trees produced before and after your change: `*.ttf` files are in the same place but you've also installed `*.otb` to `share/fonts/misc` which I'd previously overlooked. Thank you for this.

Approved (but I don't have commit rights).

Reviewed-by: endgame <endgame@users.noreply.github.com>
