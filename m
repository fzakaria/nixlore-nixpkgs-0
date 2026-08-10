From: "Re-Existentialism" <Re-Existentialism@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg-full-8.1.2: failed checking for nvcc
Date: Mon, 10 Aug 2026 16:24:48 +0000
Message-ID: <548167.c5242997882@nixpkgs.nixlore.dev>
In-Reply-To: <548167@nixpkgs.nixlore.dev>
References: <548167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548167#issuecomment-5242997882
X-GitHub-Login: Re-Existentialism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if this is known, but I found that leaving `cudaCapabilities` un-set (while keeping `cudaSupport = true;` and not overriding any packages) allows `frei0r`, `whisper-cpp`, `opencv`, and `ffmpeg` to build. I haven't tested CUDA once built though, so I don't know _what_ they build.
> 
> I tried setting it to `6.1` (Pascal, the one I need), `7.5` (Turing, the other one I need), and `8.6` (Ampere, maybe newer ones work? Nope.) and all were unable to find `nvcc` so that might narrow down the search area.

Yep it does not build for `8.9` too.
