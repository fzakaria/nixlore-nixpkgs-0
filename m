From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-browser: init at 0.8.0
Date: Mon, 07 Sep 2026 21:08:27 +0000
Message-ID: <560940.c5575648369@nixpkgs.nixlore.dev>
In-Reply-To: <560940@nixpkgs.nixlore.dev>
References: <560940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560940#issuecomment-5575648369
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Considering this is a browser (chromium), I do wonder if this package falls under that policy:
> 
> > Any security-critical fast-moving package such as Chrome or Firefox (or their forks) must have at least one committer among the maintainers, who actively reviews, merges and backports updates. This ensures no critical fixes are delayed unnecessarily, endangering unsuspecting users.
> 
> per [README.md#quick-start-to-adding-a-package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package)

I think it does, to the point that this doesn't use nixpkgs's chromium, but upstream's, so I would not even get our security updates. 
I think it best to add a flake to upstream instead of trying to get a committer here.
