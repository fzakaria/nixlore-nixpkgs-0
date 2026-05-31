From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sun, 31 May 2026 08:09:55 +0000
Message-ID: <461881.c4586136812@nixpkgs.nixlore.dev>
In-Reply-To: <461881@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#issuecomment-4586136812
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can reproduce the linking issue. The launcher runs fine, but attempting to actually run the game results in graphics drivers not being found. `-set LD_LIBRARY_PATH ${addDriverRunpath.driverLink}` _should_ be handling that.
>

> Same on both Intel & AMD.
> 
> Was it working before and something has broken, or was launching the game never tested?

It was working before, yes. I still can't narrow down what the hell changed
