From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-textobjects: 0-unstable-2025-12-27 -> 0-unstable-2026-01-03
Date: Tue, 06 Jan 2026 21:56:11 +0000
Message-ID: <477513.c3716508924@nixpkgs.nixlore.dev>
In-Reply-To: <477513@nixpkgs.nixlore.dev>
References: <477513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477513#issuecomment-3716508924
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nvim-treesitter-textobjects has already been fixed in #475611, this just updates it by one commit. Not sure if we want to merge this, but it is harmless anyway

Yes, maybe it's not needed. 

I was having issue with treesitter plugin on my nixcat not building with a recent update and discover and I stumbled uppon the issue #477425 that was having the same error message that I was having.
So I've tested to update the package and I did not have the failure, but I've also tested on `master` and still no issue building the package :shrug: 

If you think that it's too much for a single commit, feel free to close the PR :wink:
