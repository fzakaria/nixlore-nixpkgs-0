From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: go-away
Date: Wed, 31 Dec 2025 15:52:32 +0000
Message-ID: <475628.c3702426294@nixpkgs.nixlore.dev>
In-Reply-To: <475628@nixpkgs.nixlore.dev>
References: <475628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475628#issuecomment-3702426294
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this might have been caused by a go update. I can't rebuild the otherwise cached goModules output without running into this error either.

Same issue on `evcc.goModules` and it blocks me from updating the package.

cc @zowoq as Go maintainer.
