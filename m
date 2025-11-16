From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.sources.sourceByGlobs: init function
Date: Sun, 16 Nov 2025 15:59:34 +0000
Message-ID: <462272.c3538897786@nixpkgs.nixlore.dev>
In-Reply-To: <462272@nixpkgs.nixlore.dev>
References: <462272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462272#issuecomment-3538897786
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Using `builtins.filterSource`
>       This is more performant than the fileset API.
>       The downside compared to the fileset API is that any directory which matches the filter will be added to the build, even if it's empty.

Fyi if we had https://github.com/NixOS/nix/issues/8820 resolved, this shouldn't be a problem.

Tbh I'm not enthusiastic about adding new `lib.sources` functions when we have `lib.fileset` now, but I don't want to block this effort.
