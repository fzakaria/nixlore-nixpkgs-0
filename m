From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: use `fetchzip` instead of `fetchurl` for fetching zips?
Date: Thu, 21 May 2026 20:07:21 +0000
Message-ID: <498552.c4512351976@nixpkgs.nixlore.dev>
In-Reply-To: <498552@nixpkgs.nixlore.dev>
References: <498552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498552#issuecomment-4512351976
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just a small thought on this, if we do go the route of recommending `fetchurl` for most cases, then `fetchzip` is sort of an unfortunate name (heck, I only know about this whole thing from poking around source code, it's not very obvious to find the comments on it if you aren't looking)

a name like `fetchDynamicArchive` might help deter misapplication if that's the direction we go with it. (i'm just a small contributor, take this with a grain of salt I guess)
