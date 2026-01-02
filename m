From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: enable apcu per default
Date: Fri, 02 Jan 2026 22:22:50 +0000
Message-ID: <476386.c3706334262@nixpkgs.nixlore.dev>
In-Reply-To: <476386@nixpkgs.nixlore.dev>
References: <476386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476386#issuecomment-3706334262
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my tests, igbinary is also necessary for apcu to be used. (the documentation doesn’t make it obvious, but it’s also part of the debian package it recommend to use).

You would also likely want to explicitly set $wgSessionCacheType to CACHE_DB as explaine here: https://www.mediawiki.org/wiki/Manual:$wgSessionCacheType

(althought it doesn’t really work as well it should as specified in #476338)
