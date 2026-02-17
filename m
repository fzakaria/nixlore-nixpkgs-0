From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypaper: 2.7 -> 2.7-unstable-2026-01-13
Date: Tue, 17 Feb 2026 09:46:00 +0000
Message-ID: <490654.c3913449725@nixpkgs.nixlore.dev>
In-Reply-To: <490654@nixpkgs.nixlore.dev>
References: <490654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490654#issuecomment-3913449725
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > one question: should I bump to unstable or just use fetch the patches from upstream? I'll build and test unstable/head today and update the PR (bumping) EOD
> 
> Given that this does not affect `NixOS 25.11` and therefore requires no backport, and considering there is no module in NixOS for `waypaper` with options that could be broken by bumping, bumping it to unstable seems to be the most appropriate course of action.

I changed the topic to reflect that we bump the version, retested the unstable/head and change the commit. my wallpaper is changed, application work on my aarch64-linux test box. 

thanks!
