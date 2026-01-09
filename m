From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.m2crypto : 0.45.1 -> 0.46.2 (python 3.14 support)
Date: Fri, 09 Jan 2026 06:01:23 +0000
Message-ID: <478186.c3727333495@nixpkgs.nixlore.dev>
In-Reply-To: <478186@nixpkgs.nixlore.dev>
References: <478186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478186#issuecomment-3727333495
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm assuming the "finalAttrs fix" doesn't actually fix anything, it's just an updated best practice, right? I know that was under discussion for a while but was it ever officially established? Looking at [the pkgs contributing guide](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), I see that both finalAttrs and rec are used...

Is it standard practice to update to unstable sources in order to support the latest python rather than disabling the latest python version? I don't quite get how this got pulled in to an issue about google-auth-httplib2 unless that package *only* supports python-3.14 which is hard to believe.
