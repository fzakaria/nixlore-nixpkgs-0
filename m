From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kaleido: remove sbcl dependency (!!!)
Date: Fri, 24 Oct 2025 12:20:29 +0000
Message-ID: <454818.c3442846419@nixpkgs.nixlore.dev>
In-Reply-To: <454818@nixpkgs.nixlore.dev>
References: <454818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454818#issuecomment-3442846419
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 10.rebuild-linux: 101-500 
> 
> This was adding `sbcl` to _how_ many packages!?

True madness...especially when the sbcl cache is broken or busted
https://github.com/NixOS/nixpkgs/pull/444225#pullrequestreview-3372191316
Spent a couple hours yesterday figuring out why I had to manually skip 200 (mostly pure) python packages in nixpkgs-review to avoid recompilation of sbcl!

This PR should be merged ( once it works correctly, etc ).
