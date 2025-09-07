From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Sun, 07 Sep 2025 15:48:05 +0000
Message-ID: <440410.c3263862743@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3263862743
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The drop for `ghc963Binary` is blocked by the drop of GHC 9.10.1 in #439323, because the latter fails to build via `ghc984Binary`.

I’m still not convinced wrt the value anyone is going to get out of pinning 9.10.1 once 9.10.2 is the default (as opposed to pinning 9.8 or whatever), but – would using the 9.8.4 source build a la https://github.com/NixOS/nixpkgs/pull/440794#issuecomment-3263857672 work here?
