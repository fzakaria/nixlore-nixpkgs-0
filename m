From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: radicale: Should be packaged as Python library, rather than application, to allow adding plugins
Date: Wed, 13 Aug 2025 23:14:17 +0000
Message-ID: <433040.c3186127734@nixpkgs.nixlore.dev>
In-Reply-To: <433040@nixpkgs.nixlore.dev>
References: <433040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433040#issuecomment-3186127734
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just looked at `pkgs/by-name/po/poetry/package.nix` and from what I can tell it _does_ package poetry as a Python _package_ and then uses `toPythonApplication` with some override feature exposed as `passthrough.withPlugins`?

Yes, but that's only because some plugins require poetry to run their tests.
The same might be true for radicale. Which plugins do you have in mind?
