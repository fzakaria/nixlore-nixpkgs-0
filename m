From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: bun segfaults in wsl2
Date: Fri, 22 May 2026 14:16:57 +0000
Message-ID: <520383.c4519502588@nixpkgs.nixlore.dev>
In-Reply-To: <520383@nixpkgs.nixlore.dev>
References: <520383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520383#issuecomment-4519502588
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > open a PR branching Bun for WSL2 platform.
> 
> "WSL2" isn't a separate nixpkgs platform, it's just x86_64-linux, so there is no way to alter the package for WSL2 users.

Thanks for your answer.

I want to be able to test WSL2 somehow. I think, there must exist a possible solution to this to avoid causing future regressions. I know we don't have this solved right now. There must exist a possible solution, I mean. Such that packages also gets tested for WSL2 somehow. I opened an issue to discuss this [here](https://github.com/NixOS/nixpkgs/issues/523027).
