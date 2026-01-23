From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phpPackages.phpstan: Failing without composer environment
Date: Fri, 23 Jan 2026 13:29:33 +0000
Message-ID: <474098.c3790245237@nixpkgs.nixlore.dev>
In-Reply-To: <474098@nixpkgs.nixlore.dev>
References: <474098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474098#issuecomment-3790245237
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool thank you!

> It was in place... but the issue was not triggered when doing --version.

Interesting, why doesn't it have a test attribute (nix build nixpkgs#phpstan.tests.version) or does work differently with PHP packages?
Just trying to understand it.
