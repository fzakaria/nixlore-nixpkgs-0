From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.datalad: 1.3.4 -> 1.7.4
Date: Wed, 04 Nov 2026 05:22:20 +0000
Message-ID: <582474.c6623298587@nixpkgs.nixlore.dev>
In-Reply-To: <582474@nixpkgs.nixlore.dev>
References: <582474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582474#issuecomment-6623298587
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for flagging the update. It's having strange build issues, so I'll bump and fix it in another PR.

Perfect!
 
> The latest `datalad-next` now depends on the pypi-only `datalad-core` (v0.0.2 IIRC), so I'd like to hold off on packaging the update.

Yes. I also tried to build it and reverted the commit requiring the `datalad-core` but it still shows the same test errors.
