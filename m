From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskwarrior2: fix build with cmake>=4
Date: Thu, 09 Oct 2025 06:51:02 +0000
Message-ID: <450177.c3384375687@nixpkgs.nixlore.dev>
In-Reply-To: <450177@nixpkgs.nixlore.dev>
References: <450177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450177#issuecomment-3384375687
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> taskwarrior2 isn't updated anymore (the current stable is 3.x), so I think cmakeFlag is OK.
> 
Ah, that alone clears it :+1:

> BTW, I looked at making a patch/substituteInPlace, but it seems I have to _add_ a new line somewhere in CMakeLists.txt with `set(CMAKE_POLICY_VERSION_MINIMUM 3.5)`[1], which means it isn't guaranteed to fail on the next update (even though 2.x isn't receiving any more updates), since it isn't changing an existing line..
> 
> [1] I first tried changing `cmake_minimum_required (VERSION 3.0)` to `cmake_minimum_required (VERSION 3.5)` in top of CMakeLists.txt with substituteInPlace, but that had no effect.

Thanks for the clarification, and for the thorough job :pray:!
