From: "k-soomro" <k-soomro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv/ffmpeg: `mpv` fails in checkInstall due to signature issue, fixed by `ffmpeg` overlay
Date: Mon, 27 Apr 2026 08:21:21 +0000
Message-ID: <510121.c4325348663@nixpkgs.nixlore.dev>
In-Reply-To: <510121@nixpkgs.nixlore.dev>
References: <510121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510121#issuecomment-4325348663
X-GitHub-Login: k-soomro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the following error when updating my flakes on aarch64-darwin using nix-darwin. I guess this is related?

```
> /nix/var/nix/builds/nix-32379-1061473154/source/TOOLS /nix/var/nix/builds/nix-32379-1061473154/source/build
       > /nix/var/nix/builds/nix-32379-1061473154/source/build
       > Running phase: fixupPhase
       > Moving /nix/store/3zybns29b4mzawrzmmpbakjx7z3y17i7-mpv-0.41.0/share/doc to /nix/store/hw7xb4qkqj8jrb91rf0z5kxqwypk8j39-mpv-0.41.0-doc/share/doc
       > Moving /nix/store/3zybns29b4mzawrzmmpbakjx7z3y17i7-mpv-0.41.0/lib/pkgconfig to /nix/store/mpnchhr414534yj1m54wgw6kqwghf3cg-mpv-0.41.0-dev/lib/pkgconfig
       > Patching '/nix/store/mpnchhr414534yj1m54wgw6kqwghf3cg-mpv-0.41.0-dev/lib/pkgconfig/mpv.pc' includedir to output /nix/store/mpnchhr414534yj1m54wgw6kqwghf3cg-mpv-0.41.0-dev
       > checking for references to /nix/var/nix/builds/nix-32379-1061473154/ in /nix/store/3zybns29b4mzawrzmmpbakjx7z3y17i7-mpv-0.41.0...
       > patching script interpreter paths in /nix/store/3zybns29b4mzawrzmmpbakjx7z3y17i7-mpv-0.41.0
       > /nix/store/3zybns29b4mzawrzmmpbakjx7z3y17i7-mpv-0.41.0/bin/umpv: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h3l9h1vmbzvgs4x1ffl0pqbmzhlk89yl-python3-3.13.12/bin/python3"
       > /nix/store/3zybns29b4mzawrzmmpbakjx7z3y17i7-mpv-0.41.0/bin/mpv_identify.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqyw7p8wq3pr9svqw10rnk0acg1ns0hf-bash-interactive-5.3p3/bin/sh"
       > stripping (with command strip and flags -S) in  /nix/store/3zybns29b4mzawrzmmpbakjx7z3y17i7-mpv-0.41.0/lib /nix/store/3zybns29b4mzawrzmmpbakjx7z3y17i7-mpv-0.41.0/bin /nix/store/3zybns29b4mzawrzmmpbakjx7z3y17i7-mpv-0.41.0/Applications
       > checking for references to /nix/var/nix/builds/nix-32379-1061473154/ in /nix/store/mpnchhr414534yj1m54wgw6kqwghf3cg-mpv-0.41.0-dev...
       > patching script interpreter paths in /nix/store/mpnchhr414534yj1m54wgw6kqwghf3cg-mpv-0.41.0-dev
       > stripping (with command strip and flags -S) in  /nix/store/mpnchhr414534yj1m54wgw6kqwghf3cg-mpv-0.41.0-dev/lib
       > checking for references to /nix/var/nix/builds/nix-32379-1061473154/ in /nix/store/hw7xb4qkqj8jrb91rf0z5kxqwypk8j39-mpv-0.41.0-doc...
       > patching script interpreter paths in /nix/store/hw7xb4qkqj8jrb91rf0z5kxqwypk8j39-mpv-0.41.0-doc
       > checking for references to /nix/var/nix/builds/nix-32379-1061473154/ in /nix/store/h5fr45k4rpf2dr0vqffw8va35myzpdhh-mpv-0.41.0-man...
       > gzipping man pages under /nix/store/h5fr45k4rpf2dr0vqffw8va35myzpdhh-mpv-0.41.0-man/share/man/
       > patching script interpreter paths in /nix/store/h5fr45k4rpf2dr0vqffw8va35myzpdhh-mpv-0.41.0-man
       > Running phase: installCheckPhase
       > Executing versionCheckPhase
       > Did not find version 0.41.0 in the output of the command /nix/store/3zybns29b4mzawrzmmpbakjx7z3y17i7-mpv-0.41.0/bin/mpv --help
       >
       > Did not find version 0.41.0 in the output of the command /nix/store/3zybns29b4mzawrzmmpbakjx7z3y17i7-mpv-0.41.0/bin/mpv --version
```
