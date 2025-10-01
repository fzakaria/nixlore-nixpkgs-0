From: "XBagon" <XBagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tuxedo-drivers-6.16.9-4.12.2
Date: Wed, 01 Oct 2025 14:50:53 +0000
Message-ID: <447483.c3356806004@nixpkgs.nixlore.dev>
In-Reply-To: <447483@nixpkgs.nixlore.dev>
References: <447483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447483#issuecomment-3356806004
X-GitHub-Login: XBagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have some setup in your system configuration that alters the (`6.16`) kernel? Or building from an older (maybe just a few days) nixos-unstable?

Uhm, yes I guess, not sure exactly what part triggers a rebuild, but I use extraModulePackages, extraModprobeConfig and before I did some hacky attempts of kernel package version overriding, but I think I disabled that.
I did `nix flake update` right before I submitted this issue, so that shouldn't be it.
