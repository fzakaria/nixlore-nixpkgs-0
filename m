From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python3Packages.llm: 0.35 -> 0.37.1, plugin updates, and 15 new plugins
Date: Wed, 11 Nov 2026 22:51:43 +0000
Message-ID: <586490.c6809014363@nixpkgs.nixlore.dev>
In-Reply-To: <586490@nixpkgs.nixlore.dev>
References: <586490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586490#issuecomment-6809014363
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 1. CC @rhendric on this one; IDK if we want to make the bot smart enough to do this.
> 
> 
> 
> This package has an update script; any additional intelligence should go there.

Got it, my thought was that there's likely a lot of packages across Nixpkgs with patches that are picked from upstream in order to continue building with, say, GCC 16 or whatever, and if the bump to the next version hits a patch application error, there might be room for a general purpose solution.
