From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazarus: fix build
Date: Thu, 01 Oct 2026 15:27:40 +0000
Message-ID: <568901.c5934635231@nixpkgs.nixlore.dev>
In-Reply-To: <568901@nixpkgs.nixlore.dev>
References: <568901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568901#issuecomment-5934635231
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c Transgui is compiling and running right now on stable and maybe even on nixpkgs unstable and master though I haven't tried. The (confirmed) breakage comes when trying to update it to a recent master commit or here when trying to update lazarus.

Since current transgui master is still targeting gtk2 ( https://github.com/transmission-remote-gui/transgui/commit/dadabdbe208398f48d8027300338c20f3866bbac , https://github.com/transmission-remote-gui/transgui/blob/master/Makefile.fpc#L35 and https://github.com/transmission-remote-gui/transgui/blob/master/setup/unix/smoke_test_gtk2_startup.sh ), we'll probably need to look into the qt front end or even the docker image if it's stuck at qt4... 

So, given the open ended circumstances, to avoid holding back the gtk2 deprecation or lazarus work, I'm favoring marking transgui as broken.
