From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored copies of libgit2 in Rust crates
Date: Wed, 07 Oct 2026 03:48:21 +0000
Message-ID: <570939.c6030505817@nixpkgs.nixlore.dev>
In-Reply-To: <570939@nixpkgs.nixlore.dev>
References: <570939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570939#issuecomment-6030505817
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fwiw, this should be an _extremely_ automateable set of changes. i don't know if we have machinery for doing this `nativeBuildInputs` + `buildInputs` + `callPackage` argument manipulation, but if anyone who is working on this wants to work on that automation (i'd imagine some string munging in $language of choice could manage it well enough for our purposes here + the other system deps we're concerned with), that'd probably be very high value.
> 
> (not to discourage the manual migrations; i just suspect you could get more value for time by doing that)

I tried to use ast-grep to try to automate it, but didn't get it to work, but also I have never used it before.
