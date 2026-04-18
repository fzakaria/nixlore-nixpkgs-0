From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libiconvReal: make default on Darwin
Date: Sat, 18 Apr 2026 17:34:33 +0000
Message-ID: <511070.c4274228471@nixpkgs.nixlore.dev>
In-Reply-To: <511070@nixpkgs.nixlore.dev>
References: <511070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511070#issuecomment-4274228471
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linking Homebrew and MacPorts discussions here. There are more links in the discussions as well.

* Homebrew: 
https://github.com/orgs/Homebrew/discussions/4884 and https://github.com/Homebrew/homebrew-core/pull/142490#issuecomment-1752444627
* MacPorts: https://trac.macports.org/ticket/68026#comment:13

These issues don’t affect us for a few reasons:

1. Our build of GNU libiconv takes steps to present a compatible ABI with the system one;
2. We delete all libiconv headers and stubs from the SDK. There is no way to mix them accidentally; and
3. The libiconv issue with GHC/stack has a fix applied because we want to use libiconv from Nixpkgs regardless.
