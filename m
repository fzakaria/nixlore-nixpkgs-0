From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luaossl: mark broken for lua 5.5
Date: Sun, 10 May 2026 16:01:04 +0000
Message-ID: <517070.c4415717016@nixpkgs.nixlore.dev>
In-Reply-To: <517070@nixpkgs.nixlore.dev>
References: <517070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517070#issuecomment-4415717016
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's just updating the list of supported lua versions to support lua 5.5. From my point of view it's no difference from the cmake/boost patches

cmake/boost patches allow a program to build with the caveats of nixpkgs, without those you can't package the software.
Lua versions can be thought of different platforms. By merging this we are making the software work on eg. "windows" while the author intented to make it work only for "macos", it's not equivalent at all. 

What does the maintainer do when someone opens up a bug report against lua 5.5 and the maintainer mentions: "How could you make it work, my program isn't compatible with 5.5 yet ? I am using nixpkgs". Then it gives nixpkgs bad press for modifying upstream programs.

It's not because luarocks can install the program that it works correctly. I dont have the expertise nor the time to check nor the responsibility to check a program works in conditions it's not supposed to work (yet) in the first place.
