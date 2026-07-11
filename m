From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: skip extent test with profiling enabled
Date: Sat, 11 Jul 2026 16:20:00 +0000
Message-ID: <540203.c4947557575@nixpkgs.nixlore.dev>
In-Reply-To: <540203@nixpkgs.nixlore.dev>
References: <540203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540203#issuecomment-4947557575
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for confirming Linux is affected. I _did_ craft a LD_PRELOAD hack over `open` to catch the `/sys` file reads for overcommit status that _kinda_ confirmed it, but having it validated on a _real_ Linux with the _right_ knob settles it.
