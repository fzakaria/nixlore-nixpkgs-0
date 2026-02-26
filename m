From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellModules.haskellSrc2nix: move LANG and LOCALE_ARCHIVE into env
Date: Thu, 26 Feb 2026 09:50:51 +0000
Message-ID: <484750.c3965445710@nixpkgs.nixlore.dev>
In-Reply-To: <484750@nixpkgs.nixlore.dev>
References: <484750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484750#issuecomment-3965445710
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately I cannot - I don't know under which conditions it is important for cabal2nix to have `LANG` and `LOCALE_ARCHIVE` set 

No worries, I was just looking for something like this ...

> `nix-build --check --expr 'let pkgs = import ./. { }; in pkgs.haskellPackages.hackage2nix "profunctors" "5.6.3"' 2>&1`

... as a sanity check of not breaking anything immediately.

LGTM.
