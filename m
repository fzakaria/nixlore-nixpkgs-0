From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reaper-sws-extension: 2.14.0.3 -> 2.14.0.7
Date: Fri, 17 Oct 2025 21:01:27 +0000
Message-ID: <449183.c3417194897@nixpkgs.nixlore.dev>
In-Reply-To: <449183@nixpkgs.nixlore.dev>
References: <449183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449183#issuecomment-3417194897
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Could you please apply the CMake hotfix from #452817? Let's try to get this one merged instead, and I'll close #452817 once it's applied. Thanks!
> > 
> > 
> > Hi. Is the patch still necessary? I get the cmake error on `2.14.0.3`. But version `2.14.0.7` compiles for me . If it's still needed let me know, I'll add your commit to this PR.
> 
> Weird, the build failed without the CMake patch on my machine when I last checked. Please see #452617.

I think I got the same error as #452617 on my CI a couple of weeks ago. 
They added the minimum version check upstream https://github.com/reaper-oss/sws/commit/ebde5df37b4d4f82da415ef8e0777a6d7cec8665. I guess that should handle it. right?
I'll try it again tomorrow to make sure 👍
