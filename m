From: "preprocessor" <preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smc-manjari: use installFonts
Date: Mon, 07 Sep 2026 06:03:30 +0000
Message-ID: <560601.c5565790841@nixpkgs.nixlore.dev>
In-Reply-To: <560601@nixpkgs.nixlore.dev>
References: <560601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560601#issuecomment-5565790841
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we should move those steps in a postInstall hook now that we use installFonts ?

By setting `makeFlags = [ "INSTALLPATH=." ];` I was able to override the default build path of the Makefile to the root of the derivation. This lets the make and the postInstallHook run cleanly.
