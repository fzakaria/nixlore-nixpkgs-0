From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cgit: add gitHttpBackend options
Date: Sat, 03 Jan 2026 12:15:13 +0000
Message-ID: <475112.c3707015868@nixpkgs.nixlore.dev>
In-Reply-To: <475112@nixpkgs.nixlore.dev>
References: <475112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475112#issuecomment-3707015868
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also considered that. The thing is there's an extraConfig option and having the strict-export in there couldn't be easily detected. What do you think?

`extraConfig` being an escape-hatch that can effectively circumvent assertions is true for quite a few NixOS modules. I think just checking `settings` there would be good enough. 
Do you want to give it go? Fine with me either way; I am happy to merge this without

> I'd consider it a security fix. I'll add some tests :)

Thanks, tests look good. (I personally would have de-duplicated more of the common attributes, but that's a matter of taste and too nit-picky to block anything here.

Also: Agreed w.r.t. to the backport.
