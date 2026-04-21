From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-legacy: deprecate
Date: Tue, 21 Apr 2026 14:16:34 +0000
Message-ID: <510623.c4289245543@nixpkgs.nixlore.dev>
In-Reply-To: <510623@nixpkgs.nixlore.dev>
References: <510623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510623#issuecomment-4289245543
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The assertion introduced in #472119 always evaluates the `-legacy` out path and therefore always prints a warning now. I think we should find a better way to manage this deprecation.
> 
> Quick fix would be to have the assertion look at pname instead of out path.

Thanks for pointing out, should be fixed in #512097
