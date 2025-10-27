From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kaleido: remove sbcl dependency (!!!)
Date: Mon, 27 Oct 2025 17:11:25 +0000
Message-ID: <454818.c3452429454@nixpkgs.nixlore.dev>
In-Reply-To: <454818@nixpkgs.nixlore.dev>
References: <454818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454818#issuecomment-3452429454
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> True madness...especially when the sbcl cache is broken or busted
> https://github.com/NixOS/nixpkgs/pull/444225#pullrequestreview-3372191316
> Spent a couple hours yesterday figuring out why I had to manually skip 200 (mostly pure) python packages in nixpkgs-review to avoid recompilation of sbcl!

Yes, that's how I noticed it as well. My music library manager (`pkgs.beets`) started building `sbcl` from source!!

@sarahec Thanks for the `nixpkgs-review` run, especially on Linux, which is a bit annoying for me to access.

@Pandapip1 Thanks for the manual verification, super helpful! I'll see if I can fix this quickly, but I don't think I'll be putting more than an hour or so of effort into it.
