From: "skiinganchor" <skiinganchor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql: not possible to upgrade from postgres 16 to 17 (new default on NixOS 25.11)
Date: Sat, 03 Jan 2026 06:48:34 +0000
Message-ID: <476263.c3706837750@nixpkgs.nixlore.dev>
In-Reply-To: <476263@nixpkgs.nixlore.dev>
References: <476263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476263#issuecomment-3706837750
X-GitHub-Login: skiinganchor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bstanderline my upgrade process was standard:
1. read release notes to see renamed options
1. point inputs to 25.11
1. flake update
1. nixos rebuild switch

as for postgres, I was not point to a specific version package, but since the upgrade did not work now I am pointing at postgres_16.

did you do the upgrade for nixos and postgres as well? did it work?
