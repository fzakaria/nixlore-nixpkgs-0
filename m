From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sat, 07 Feb 2026 12:59:51 +0000
Message-ID: <478109.c3864477086@nixpkgs.nixlore.dev>
In-Reply-To: <478109@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#issuecomment-3864477086
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as an [unusual downstream user](https://github.com/finix-community/finix/blob/3c59c762c163a8565d269716fa396f76b8349a18/tests/lib/driver.nix) of the nixos testing system i would love to validate that this change doesn't bring any hard dependencies on `nspawn` - sounds like there is not, but i thought it would be great to verify :)

Completely unrelated to this PR but probably helpful for you @aanderse: Nowadays the test driver is a function that needs to be called with `pkgs.python3Packages.callPackage` because we made it a true python package. It might be beneficial to add it to the toplevel `pkgs.python3Packages` as a real package, which would also make overrides easier for you.
