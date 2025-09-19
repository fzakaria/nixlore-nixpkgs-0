From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.callHackageDirect: add optional candidate attribute
Date: Fri, 19 Sep 2025 18:24:25 +0000
Message-ID: <444084.c3313318610@nixpkgs.nixlore.dev>
In-Reply-To: <444084@nixpkgs.nixlore.dev>
References: <444084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444084#issuecomment-3313318610
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems nixfmt touches too much - the whole file reindented:

That's because you're probably on an old channel or whatever and `pkgs.nixfmt` is the classic formatter and not the one we're using in Nixpkgs.

You have multiple way to call the right one:
- `nix fmt`
- `nix-shell` and then `treefmt`
- use `pkgs.nixfmt-rfc-style` directly
