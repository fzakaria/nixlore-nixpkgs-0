From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/vim: fix instructions on vim-plugins-updater update
Date: Sat, 30 Aug 2025 11:01:56 +0000
Message-ID: <438307.c3239190974@nixpkgs.nixlore.dev>
In-Reply-To: <438307@nixpkgs.nixlore.dev>
References: <438307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438307#issuecomment-3239190974
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Implementing this in the update script is problematic because we have to check for both mini.nvim and mini-nvim
> 
> Wouldn't it be enough to just normalise the argument? I.e. if the caller passes in `mini.nvim`, normalise it to `mini-nvim`. Then we just have to check for `mini-nvim`. This avoids confusion, as the caller can pass in either.

Oh, you are right, I confused some variables. Created https://github.com/NixOS/nixpkgs/pull/438585
