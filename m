From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tclreadline: segfaults when used together with tcl-9_0
Date: Tue, 07 Apr 2026 12:29:40 +0000
Message-ID: <507575.c4198947464@nixpkgs.nixlore.dev>
In-Reply-To: <507575@nixpkgs.nixlore.dev>
References: <507575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507575#issuecomment-4198947464
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we need variants for all tcl packages. The stubs mechanism isn't enough to support a major upgrade (8.x -> 9.x).

I've been planning to do this for a while. I just opened #507589 to track it.

Right now I'm waiting for a bunch of Tcl changed to [get to master](https://nixpk.gs/pr-tracker.html?pr=500462) so I can avoid merge conflicts while working on tcl9Packages.
