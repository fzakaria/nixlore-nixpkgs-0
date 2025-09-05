From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang: not pulled from cache using nixos-unstable instead of nixpks-unstable
Date: Fri, 05 Sep 2025 09:17:21 +0000
Message-ID: <440352.c3257665452@nixpkgs.nixlore.dev>
In-Reply-To: <440352@nixpkgs.nixlore.dev>
References: <440352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440352#issuecomment-3257665452
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Im pretty sure, yeah, i also have the follow input everywhere, here is my flake.lock if it helps :)
> 
> By the way, thank you for taking your time here, I appreciate it!
> 
> Details

i think i know why. there's been multiple issues where people have been building a bunch of packages from source.

nixpkgs-unstable (what i use for darwin) doesn't have this issue. all my derivations are fetched from the cache.

nixos-unstable, however, seems to not have an up to date cache (?) which doesn't make sense since its older than nixpkgs-unstable.

anyway, i'd try switching and see what happens.
