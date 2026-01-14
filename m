From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fire: disable testFireAsyncio for Python 3.14
Date: Wed, 14 Jan 2026 19:01:13 +0000
Message-ID: <480040.c3751133233@nixpkgs.nixlore.dev>
In-Reply-To: <480040@nixpkgs.nixlore.dev>
References: <480040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480040#issuecomment-3751133233
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You don't need to go to -unstable, you can disable one test: `testFireAsyncio` with the comment `#RuntimeError: There is no current event loop in thread 'MainThread'.`
> 
> It's a real pain to maintain -unstable package, especially when version `x` becomes `x-unstable` as r-ryantm will keep trying to "upgrade" it to `x`. It's better to disable the broken test.

I wasn't aware, thanks
I can see why that's the preferred solution
