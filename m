From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq-kernel: add license to wrapper
Date: Fri, 11 Sep 2026 04:00:08 +0000
Message-ID: <562117.c5629238694@nixpkgs.nixlore.dev>
In-Reply-To: <562117@nixpkgs.nixlore.dev>
References: <562117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562117#issuecomment-5629238694
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > i don't think this is meaningful or an improvement, and misleading at worst
> 
> This has the longer-term benefit of being able to enforce that all packages have a license in `nixpkgs-vet`, which I think is worth that risk.

we can add this as a ratchet and enforce it for new packages without this...

this is very misleading. imo I think the wrapped packages should inherit the main packages license. to imply that coq is MIT licensed is very wrong.

I'm usually for treewide improvements like this, but this seems like the wrong approach.
