From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-key-value-aio: drop pytest-xdist due to test crashes
Date: Tue, 27 Jan 2026 19:17:55 +0000
Message-ID: <484275.c3807049704@nixpkgs.nixlore.dev>
In-Reply-To: <484275@nixpkgs.nixlore.dev>
References: <484275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484275#issuecomment-3807049704
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I still get crashing workers...
> > ```
> > py-key-value-aio-aarch64-darwin> ........................................................................ [ 45%]
> > py-key-value-aio-aarch64-darwin> ............................s..................[gw0] node down: Not properly terminated
> > py-key-value-aio-aarch64-darwin> F
> > py-key-value-aio-aarch64-darwin> replacing crashed worker gw0
> > ```
> 
> $badword. I'll go see what's runnng around 45-47%. Worse comes to worse, I could disable doCheck for Darwin (or drop `pytest-xdist` but that will require a bit postPatch fixup as well.)

I would try to disable `pytest-xdist` first then.
