From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: mark as broken haskellPackages last successful Hydra build from 2015 to 2024
Date: Fri, 07 Nov 2025 16:17:19 +0000
Message-ID: <459465.c3503469281@nixpkgs.nixlore.dev>
In-Reply-To: <459465@nixpkgs.nixlore.dev>
References: <459465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459465#issuecomment-3503469281
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll defer to @sternenseemann for the moment, because he is currently responsible for the haskell-updates branch (even though that doesn't target the branch, that doesn't really matter).

We do mark packages as broken automatically, but only in general, I believe, not for specific platforms. I'm not 100% sure whether there is any tooling or mechanism to extend this to other platforms on our side, yet.
