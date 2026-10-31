From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlt: fix darwin build
Date: Sat, 31 Oct 2026 20:04:36 +0000
Message-ID: <581493.c6548479873@nixpkgs.nixlore.dev>
In-Reply-To: <581493@nixpkgs.nixlore.dev>
References: <581493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581493#issuecomment-6548479873
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thetayloredman I am kind of confused why synfigstudio builds fine on your system because the build failure didn't seem to be transient. Weird...

For the record, the last few lines of the failure are these:
```
No input file provided.
Synfig 1.5.5
Usage: /nix/store/0wm8m5xaxhccpqm9asvcrc1sv8aqizww-synfig-1.5.5/bin/synfig [options] ([sif file] [specific options])
No input file provided.
Synfig 1.5.5
Usage: /nix/store/0wm8m5xaxhccpqm9asvcrc1sv8aqizww-synfig-1.5.5/bin/synfig [options] ([sif file] [specific options])
make[2]: *** [Makefile:1388: clear_redo_icon.png] Error 10
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [Makefile:1388: clear_undo_icon.png] Error 10
make[2]: Leaving directory '/nix/var/nix/builds/nix-73255-331372562/source/synfig-studio/images'
make[1]: *** [Makefile:699: all-recursive] Error 1
make[1]: Leaving directory '/nix/var/nix/builds/nix-73255-331372562/source/synfig-studio'
make: *** [Makefile:535: all] Error 2
```
