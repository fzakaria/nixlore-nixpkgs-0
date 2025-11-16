From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.sources.sourceByGlobs: init function
Date: Sun, 16 Nov 2025 16:15:37 +0000
Message-ID: <462272.c3538913356@nixpkgs.nixlore.dev>
In-Reply-To: <462272@nixpkgs.nixlore.dev>
References: <462272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462272#issuecomment-3538913356
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fyi if we had https://github.com/NixOS/nix/issues/8820 resolved, this shouldn't be a problem.

I wasn't aware of that. Thanks for the reference.

> Tbh I'm not enthusiastic about adding new lib.sources functions when we have lib.fileset now, but I don't want to block this effort.

And conversely I'm not enthusiastic about the fileset API and prefer to use the much simpler builtin source filtering mechanisms that also happen to be _a lot_ easier to reason about the performance of.
