From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.panel: 1.9.4 -> 1.10.0; adopt
Date: Thu, 12 Nov 2026 23:42:45 +0000
Message-ID: <587368.c6839255557@nixpkgs.nixlore.dev>
In-Reply-To: <587368@nixpkgs.nixlore.dev>
References: <587368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587368#issuecomment-6839255557
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Strange, I searched the PRs first. (Draft PRs can be missing in the search).
> > I'm testing on Darwin now. Once that PR langs, I'll fix `finalAttrs` and include myself in the list.
> 
> But the other one is using the wheel, it's maybe better to use the sdist

I came back around to using the wheel, as using the sdidt was getting a bit ridiculous (fetch github source, fetch npm deps for the typescript build, fetc hpipy for the sdist...)
