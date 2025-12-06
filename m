From: "fuma-afk" <fuma-afk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: floorp
Date: Sat, 06 Dec 2025 15:57:59 +0000
Message-ID: <465600.c3620621372@nixpkgs.nixlore.dev>
In-Reply-To: <465600@nixpkgs.nixlore.dev>
References: <465600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465600#issuecomment-3620621372
X-GitHub-Login: fuma-afk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have this happening to my laptop which was behind in updates,

on my desktop i was able to just update flake and floorp built.

my laptop REFUSES to do that somehow.

i tried deleting my lock and regenerating again after a nix flake update, i tried repairing the store and i tried cleaning garbage collect.
it doesn't want to budge..

i don't think this is related but i'm asking for help on this since it appears i'm not alone.


edit: after banging my head for hours trying to chase the issue i ended up bruteforcing it and i exported the nix store of floorp from my working desktop and imported it into my laptop. Then rebuilt, removed it, garbage collect deleted it and re-added it to my package list.

fun times.

it's scary crap so i really hope nobody else has to endure it
