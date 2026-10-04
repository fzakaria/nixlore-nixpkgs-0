From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rxvt-unicode: fix build
Date: Sun, 04 Oct 2026 05:30:53 +0000
Message-ID: <568978.c5976948218@nixpkgs.nixlore.dev>
In-Reply-To: <568978@nixpkgs.nixlore.dev>
References: <568978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568978#issuecomment-5976948218
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd suggest the patch route. This is the only package that would pull in a `gcc15Stdenv` for me atm. As an additional note this ends up on systems that do [environment.enableAllTerminfo](https://search.nixos.org/options?channel=unstable&query=terminfo&type=options#show=option%253Aenvironment.enableAllTerminfo) rather than explicitly install `rxvt-*`.
> Temporary overlay

it should only pull in terminfo output though, maybe it does not have a runtime dependency anyway, if you do not build it.
