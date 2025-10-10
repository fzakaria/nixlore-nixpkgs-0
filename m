From: "cromachina" <cromachina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Build Failures with CMake 4
Date: Fri, 10 Oct 2025 13:44:44 +0000
Message-ID: <445447.c3390225258@nixpkgs.nixlore.dev>
In-Reply-To: <445447@nixpkgs.nixlore.dev>
References: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3390225258
X-GitHub-Login: cromachina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix cannot dictate to random projects about their dependencies "hey you need to updated cmake to 4 in your project **because Nix said so**". Just because some project doesn't hop on the latest cmake, doesn't mean that their project is "stale", and  I don't see any mention of "CVE" or "security" so this seems extra pointless. Part of the allure of Nix is that you can have older versions of dependencies so that old projects can stay alive and not conflict with newer dependencies, this is literally in the first "NIX PILL", this is what pulled me in! Feels like this change and everyone in here saying "nooo don't make `cmake3` and `cmake4` packages" is users like me being lied to about what nix is supposed to be and what it solves.

https://nixos.org/guides/nix-pills/01-why-you-should-give-it-a-try.html
>What does all this mean? It means that you could run mysql 5.2 with glibc-2.18, and mysql 5.5 with glibc-2.19. You could use your python module with python 2.7 compiled with gcc 4.6 and the same python module with python 3 compiled with gcc 4.8, all in the same system.
>
>In other words: no dependency hell, not even a dependency resolution algorithm. Straight dependencies from derivations to other derivations.
>
>From an administrator's point of view: if you want an old PHP version for one application, but want to upgrade the rest of the system, that's not painful any more.
>
>From a developer's point of view: if you want to develop webkit with llvm 3.4 and 3.3, that's not painful any more.
