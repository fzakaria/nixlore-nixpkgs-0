From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: _ prefix attribute names that would need quoting
Date: Wed, 22 Oct 2025 09:58:18 +0000
Message-ID: <453366.c3431480956@nixpkgs.nixlore.dev>
In-Reply-To: <453366@nixpkgs.nixlore.dev>
References: <453366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453366#issuecomment-3431480956
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me that we ideally merge this together with an update to cabal2nix that makes it also generate function arguments in this scheme. I'm currently chipping away at this.

First, I need to release language-nix 2.3.0 for which I'm in the process of expanding test coverage which also entails fixing some bugs, but I've got the bulk of the work done (locally), I think.

After that, we can release cabal2nix for which I don't see many blockers except finalizing changelogs and merging the attribute mangling PR.
