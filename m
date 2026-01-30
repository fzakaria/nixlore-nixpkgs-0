From: "lonyelon" <lonyelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Booting stuck at "Reached target graphical interface" after installing nvidia proprietary drivers (FIXED)
Date: Fri, 30 Jan 2026 11:21:23 +0000
Message-ID: <479245.c3823198508@nixpkgs.nixlore.dev>
In-Reply-To: <479245@nixpkgs.nixlore.dev>
References: <479245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479245#issuecomment-3823198508
X-GitHub-Login: lonyelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having the same issue, but it is not as easy to solve.

I can get to TTY2 with ALT+F2. TTY1 is loaded but dead (no error).

Now the interesting thing: I went back to an older version of my config that did work, and rebuilt the system. It worked (of course). But then I copied that flake.lock to my master branch and now my current configuration works again, so it must be one of my inputs that is messing up my system, but I don't know which (probably nixpkgs-unstable).

Tested this on two systems, one with nvidia gpu (I suspected it was nvidias fault) and one thinkpad x220. Same results.

Very weird.
