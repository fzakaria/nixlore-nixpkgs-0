From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell{,Packages}: use recurseIntoAttrs
Date: Fri, 05 Sep 2025 06:36:25 +0000
Message-ID: <437195.c3257235127@nixpkgs.nixlore.dev>
In-Reply-To: <437195@nixpkgs.nixlore.dev>
References: <437195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437195#issuecomment-3257235127
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are doing `nix-instantiate -A haskell.packages.native-bignum.recurseForDerivations`. I mean.. if that attribute doesn't exist, that is bound to fail. Could you elaborate in which other way this can trigger a problem?
