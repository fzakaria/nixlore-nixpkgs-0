From: "samuelskovbakke" <samuelskovbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetch: 2.1.0 -> 2.3.0
Date: Sun, 30 Aug 2026 22:05:11 +0000
Message-ID: <555176.c5471539560@nixpkgs.nixlore.dev>
In-Reply-To: <555176@nixpkgs.nixlore.dev>
References: <555176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555176#issuecomment-5471539560
X-GitHub-Login: samuelskovbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is the failed backport something I need to concern myself with or is it fine to leave it as is?
> 
> Since this is a non-breaking release with a security fix, it's generally recommended to do the backport. (It would also add you as a maintainer on the stable branch, which makes it easier to do backports in the future.) It's not strictly required if you don't want to deal with it though.

I don't believe that the package even exists on the stable branches... It is currently only in the unstable.
