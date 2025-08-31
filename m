From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keyguard: 1.13.0 -> 1.14.1
Date: Sun, 31 Aug 2025 21:53:13 +0000
Message-ID: <438829.c3240438624@nixpkgs.nixlore.dev>
In-Reply-To: <438829@nixpkgs.nixlore.dev>
References: <438829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438829#issuecomment-3240438624
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The **ABSOLUTE WILD GOOSE CHASE** I went on.... ;-; It drained me... the errors sent me doing the most insane shit known to man... At one point I got so desperate I copied a script out of the store, made myself owner and chmod 755'd it, and then edited it by hand while building paths in the repl.... I got desperate...
> 
> All that just to find out I didn't update the jdk17 to jdk21....
> 
> I never want to touch anything Java or Gradle again.

Understandable. I tried to tackle this yesterday too, but gave up after a few cryptic error messages. 

> Also I'd like some comments on [33525ac](https://github.com/NixOS/nixpkgs/commit/33525ac72b7a230442f388207ecf45a719794935) The program wasnt rendering and spitting out errors when I first tried to run it, so it was a fairly simple fix, but what concerns me is how did no one else fix it before me? Really leads me to suspect it was that was for some unintuitive reason.

I think it was already broken on `master` when I tried, which was a part of the reason why I gave up. But I might be misremembering things.
