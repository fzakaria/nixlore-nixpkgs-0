From: "samos667" <samos667@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: fix overflowing `fromHexString` tests and example
Date: Fri, 15 Aug 2025 04:55:06 +0000
Message-ID: <433710.c3190608062@nixpkgs.nixlore.dev>
In-Reply-To: <433710@nixpkgs.nixlore.dev>
References: <433710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433710#issuecomment-3190608062
X-GitHub-Login: samos667
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I'm off the mark, but why does fromHexString use builtins.fromTOML?
And what is this new lib.network? It doesn't seem to be used anywhere in Nixpkgs, and it's the only thing that depends on fromHexString.
I would like to see network support in Nixpkgs, but it seems to me to be more of a POC than anything else.
A more complete implementation that I personally use is: https://github.com/oddlama/nixos-extra-modules/blob/main/lib/net.nix
based on https://github.com/oddlama/nixos-extra-modules/blob/main/lib/netu.nix for IP parsing.
