From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoneminder: 1.36.35 -> 1.36.36, fix building against FFmpeg 8.0
Date: Sat, 15 Nov 2025 16:00:42 +0000
Message-ID: <448601.c3536621713@nixpkgs.nixlore.dev>
In-Reply-To: <448601@nixpkgs.nixlore.dev>
References: <448601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448601#issuecomment-3536621713
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the following error now occurs:

```
zoneminder> /build/source/src/zm_ffmpeg.cpp: In function 'void zm_free_codec(AVCodecContext**)':
zoneminder> /build/source/src/zm_ffmpeg.cpp:604:5: error: 'avcodec_close' was not declared in this scope; did you mean 'avio_close'?
zoneminder>   604 |     avcodec_close(*ctx);
zoneminder>       |     ^~~~~~~~~~~~~
zoneminder>       |     avio_close
```
