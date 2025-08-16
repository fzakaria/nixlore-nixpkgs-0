From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.volt: fix pname
Date: Sat, 16 Aug 2025 15:11:47 +0000
Message-ID: <434195.c3193728948@nixpkgs.nixlore.dev>
In-Reply-To: <434195@nixpkgs.nixlore.dev>
References: <434195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434195#issuecomment-3193728948
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > However, plugin managers like Lazy.nvim expect pname to match the name of the git repository, hence the override of pname in this PR.
> 
> Should we proactively apply that to the other plugins with prefixes that don't match their upstream repo?

Good point! Then this is something we need to address in the updater. Although we can merge this as is for now
