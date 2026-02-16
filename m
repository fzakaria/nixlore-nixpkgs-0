From: "Coca162" <Coca162@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] space-station-14-launcher: 0.36.1 -> 0.37.1; add coca to maintainers
Date: Mon, 16 Feb 2026 15:15:15 +0000
Message-ID: <481724.c3909020475@nixpkgs.nixlore.dev>
In-Reply-To: <481724@nixpkgs.nixlore.dev>
References: <481724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481724#issuecomment-3909020475
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Found out why the comment for `name` exists, if you set version it will break connecting.
> 
> Amazing...
> 
> Could you check if it works if you inherit `version` but leave the `name = "..."`? This is the current setup on `master` so hopefully it works.

It does not work, it seems the commit https://github.com/NixOS/nixpkgs/commit/74d587a4d31b436ee616120b57281501f04910e2 edited the package to inherit it and broke it without properly testing for functionality :confused: 

Hopefully the addition of the comment should prevent this in the future
