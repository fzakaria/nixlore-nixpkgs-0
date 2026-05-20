From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro: move to pkgs/by-name
Date: Wed, 20 May 2026 19:02:36 +0000
Message-ID: <522287.c4501697143@nixpkgs.nixlore.dev>
In-Reply-To: <522287@nixpkgs.nixlore.dev>
References: <522287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522287#issuecomment-4501697143
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kind of strange, but seems to work. `pkgs/by-name` isn't really setup for package sets. 

`tclPackages` is in a by-name structure: https://github.com/NixOS/nixpkgs/blob/dfbf2b08e34cf2a7de7a9af39041e87a588d13cc/pkgs/top-level/tcl-packages.nix but outside of `by-name`.

Then there are issues about `by-name` package sets:
#432625
#482537 


But this is about moving a package set to `by-name` without the package set itself by a `by-name` structure. I wonder if the bot will even be able to handle that?
