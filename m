From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr: 3.5.2 -> 3.5.4
Date: Fri, 27 Nov 2026 04:38:11 +0000
Message-ID: <589853.c7209963209@nixpkgs.nixlore.dev>
In-Reply-To: <589853@nixpkgs.nixlore.dev>
References: <589853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589853#issuecomment-7209963209
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I build `openexr.tests` with this atop nixpkgs master, I get
> 
> > substituteStream() in derivation python3.14-openexr-3.5.4: ERROR: pattern cmake.targets doesn't match anything in file 'pyproject.toml'
> 
> but I don't think that needs to block merging this security fix.

It would have been as simple as removing a line from `postPatch`. I added a commit to python-updates.
