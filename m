From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build: gnutls-3.8.10 testsuite fails on zen5
Date: Fri, 05 Sep 2025 22:21:25 +0000
Message-ID: <440279.c3259915758@nixpkgs.nixlore.dev>
In-Reply-To: <440279@nixpkgs.nixlore.dev>
References: <440279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440279#issuecomment-3259915758
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> nix-repl> pkgs2 = import <nixpkgs> { hostPlatform = { system = "x86_64-linux"; gcc.arch = "znver5"; gcc.tune = "znver5"; }; }
>
> nix-repl> :b pkgs2.gnutls

Same passing output for me, but 'downloading from cache.nixos' blinks up for a moment, so I'm not sure it even attempts to build the package, like nixos-build does.
