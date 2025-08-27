From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate lib.inNixShell
Date: Wed, 27 Aug 2025 11:16:31 +0000
Message-ID: <436814.c3227789112@nixpkgs.nixlore.dev>
In-Reply-To: <436814@nixpkgs.nixlore.dev>
References: <436814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436814#issuecomment-3227789112
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/cabal2nix/pull/665



> Note that the `shellAware` function for Haskell packages also uses it.

A couple of functions, yes. It does not look like we can redesign those in Nixpkgs to take advantage of auto-calling, so I'm hoping that the warning just makes existing users aware of these problems.

I also think we should stop advertising `developPackage` anywhere. It does have this problem, isn't very flexible and there are better alternatives in my opinion.
