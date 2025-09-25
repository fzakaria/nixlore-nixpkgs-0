From: "RisGar" <RisGar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doomrunner: fix postInstall on darwin
Date: Thu, 25 Sep 2025 22:40:45 +0000
Message-ID: <446176.c3336150239@nixpkgs.nixlore.dev>
In-Reply-To: <446176@nixpkgs.nixlore.dev>
References: <446176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446176#issuecomment-3336150239
X-GitHub-Login: RisGar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for your contribution! Changes look good. I don't have a Darwin system, so I can't actually test it. I suppose my only concern is the icon for the app--does it show up on Darwin as expected?

Yes, the icon works when I tested it locally as it should be included in the `.app` folder during build

> It can be culled down if you think that's better.

After looking at the documentation of DoomRunner I found that it doesn't really specify what exactly it is compatible with, so I presume leaving it as all should be fine.
