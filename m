From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: livebook
Date: Thu, 24 Jul 2025 23:37:11 +0000
Message-ID: <427329.c3115330567@nixpkgs.nixlore.dev>
In-Reply-To: <427329@nixpkgs.nixlore.dev>
References: <427329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427329#issuecomment-3115330567
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is probably #423137.  I'll know for sure tomorrow.

It's in staging, but not in master yet:

https://nixpk.gs/pr-tracker.html?pr=423137

Rant: Man, livebook sure does depend on a lot of things.  I wouldn't have guessed gcc, two versions of llvm, clang, ruby, python, perl, gtk, webkitgtk, qt6, and ghc are all necessary to build it, but they are.  After this, I might see if I can get it to build on one of the `beamMinimal` package sets since that should at least cut out the graphical toolkits.
