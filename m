From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phpPackages.phpstan: Failing without composer environment
Date: Sun, 18 Jan 2026 19:35:22 +0000
Message-ID: <474098.c3765656142@nixpkgs.nixlore.dev>
In-Reply-To: <474098@nixpkgs.nixlore.dev>
References: <474098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474098#issuecomment-3765656142
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the first time it happen in Nix and this is something I already reported upstream via private chat with the PHPStan author.

He replied that we should not build PHPStan from sources because the only supported channel is the PHAR distribution.

While I don't personally agree with that, I guess we will have to switch to the PHAR distribution channel in case the issue is still present in the next release.
