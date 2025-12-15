From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.{ghc902Binary,ghc984Binary}: don't expose
Date: Mon, 15 Dec 2025 09:01:38 +0000
Message-ID: <469851.c3654515989@nixpkgs.nixlore.dev>
In-Reply-To: <469851@nixpkgs.nixlore.dev>
References: <469851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469851#issuecomment-3654515989
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. It makes downstream workarounds for certain things via overlays basically impossible or extremely brittle by forcing users to reimplement substantial parts of Nixpkgs in their overlay.

Could you give some examples of where overrides are needed for the binary package sets? AFAIU, there are no meaningful packages in there, because they are all shipped with the binary distribution itself. So overrides don't make sense here. This can nicely be seen by the current `configuration-ghc.9.0.x.nix` file.

(which also makes me wonder btw, whether we should actually include the `configuration-ghc...` file for binary package sets at all - which in turn makes me wonder... whether we even need *any* package sets for the binary package?)

I'm probably missing a piece in understanding the binary distribution / compiler.
