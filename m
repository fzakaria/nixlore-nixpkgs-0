From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phpPackages.phpstan: Failing without composer environment
Date: Fri, 23 Jan 2026 13:34:05 +0000
Message-ID: <474098.c3790261935@nixpkgs.nixlore.dev>
In-Reply-To: <474098@nixpkgs.nixlore.dev>
References: <474098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474098#issuecomment-3790261935
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's totally fine to ask I would say !

The PHPStan package (old and current) uses `versionCheckHook` (https://github.com/NixOS/nixpkgs/blob/4ab1ba18e39d1e9546842855aea5de53339d7bf7/pkgs/by-name/ph/phpstan/package.nix#L37), so, it gets executed when building the derivation.
