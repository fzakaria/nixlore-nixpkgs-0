From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-swap: fix whisper-cpp FFmpeg format conversions
Date: Tue, 06 Jan 2026 12:12:29 +0000
Message-ID: <466621.c3714480756@nixpkgs.nixlore.dev>
In-Reply-To: <466621@nixpkgs.nixlore.dev>
References: <466621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466621#issuecomment-3714480756
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for playing with llama-swap.
If you're happy to share a snippet of your nixos config you're using with whisper-cpp that'd be much appreciated. I might use that for testing going forward.

I'm not sure moving the working dir of llama-swap only because of whisper-cpp is the best idea.

It also seems like whisper-cpp has been adjusted to properly specify where the file should be output to and later read from
https://github.com/ggml-org/whisper.cpp/commit/2551e4ce98db69027d08bd99bcc3f1a4e2ad2cef

Once there's a release with that fix/feature I'd be inclined to revert this.
