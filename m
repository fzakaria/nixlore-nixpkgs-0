From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.cc-wrapper.supported: update list of aliases
Date: Tue, 09 Sep 2025 17:07:11 +0000
Message-ID: <441108.c3271578784@nixpkgs.nixlore.dev>
In-Reply-To: <441108@nixpkgs.nixlore.dev>
References: <441108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441108#issuecomment-3271578784
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The other alternative, for package sets, would be to have a way to inject aliases into package sets in `aliases.nix`. That sounds kind of hard, though; we do it in `nixos/rename.nix`, but the module system is a lot more structured than our package sets.

I thought about this, too, but rejected it because of complexity.

> Maybe it can work if we assume everyone is doing the right thing with scopes along the way.

I think that's a stretch. But yes... we need to standardize all package sets to use the same interfaces and implementation.... *big* task :)

> I do think that we should improve the `!config.allowAliases` UX by having the aliases throw/abort with their helpful message whenever they are used, directly or in `callPackage`, if possible. “Why is this package that totally exists not available?” is a not uncommon point of confusion.

Fully agree.
