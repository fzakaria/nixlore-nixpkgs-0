From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.anyconfig: disable broken tests on python 3.14
Date: Fri, 09 Jan 2026 21:51:04 +0000
Message-ID: <478244.c3730684695@nixpkgs.nixlore.dev>
In-Reply-To: <478244@nixpkgs.nixlore.dev>
References: <478244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478244#issuecomment-3730684695
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why the change to build from GitHub? Is that unrelated to the build error?

@tboerger yes, it's unrelated to the build error. We prefer building from a repo over a package manager (pypi, npm, etc.) for 1) source code security (much harder to have a bad package dropped into us) and, 2) visibility into issues and PRs. 

Also, the `finalAttrs` change has been in the works for years but just landed this week. It makes it easier to override a package to, for example, pin its version.
