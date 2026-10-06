From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] picard: 2.13.3 -> 3.0
Date: Tue, 06 Oct 2026 15:11:00 +0000
Message-ID: <570508.c6019271913@nixpkgs.nixlore.dev>
In-Reply-To: <570508@nixpkgs.nixlore.dev>
References: <570508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570508#issuecomment-6019271913
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `fpcalc` is no longer on the wrapper's PATH, so AcoustID scanning break - `No such file or directory program='fpcalc'`

Nice catch, thanks!

> (I do not have a mac, but) `aarch64-darwin` `buildInputs` is only `qtbase`, lost `qtmultimedia` and `gstreamer`

Another nice catch, I wasn't sure about this one and I think this makes sense now.

> Launching prints a warning to stderr because Qt Multimedia can't find libpipewire:

I too noticed this, and I'm not too worried - I managed to play files from it.
