From: "kryzar" <kryzar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: requireSageTests defaults to true, forcing sage-tests builds
Date: Wed, 01 Jul 2026 17:23:50 +0000
Message-ID: <536700.c4858301471@nixpkgs.nixlore.dev>
In-Reply-To: <536700@nixpkgs.nixlore.dev>
References: <536700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536700#issuecomment-4858301471
X-GitHub-Login: kryzar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been thinking about this, tho I nearly don't know enough about Nix technicalities to feel comfortable creating an issue. But, sage tests **take a very long time** whenever the package is built, and Sage tests are run for each PR upstream (and before each release). I honestly think this should be optional (and even defaulted to not running the tests), and we should give an easy and quick way for the users to opt out running the tests. There are also always a few tests that fail, but the output is somewhere in the log making it very hard to find, and sage has so much math that failed tests concern only a small part of the code.
