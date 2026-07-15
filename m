From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] vivaldi: 8.0.4033.54 -> 8.1.4087.48
Date: Wed, 15 Jul 2026 15:43:12 +0000
Message-ID: <540876.c4982495303@nixpkgs.nixlore.dev>
In-Reply-To: <540876@nixpkgs.nixlore.dev>
References: <540876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540876#issuecomment-4982495303
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I note Chimera has this patch for chromium: https://git.omada.cafe/chimera-linux/cports/src/branch/master/main/chromium/patches/cr150-ffmpeg-no-agtm.patch

> Subject: [PATCH] Revert "ffmpeg_demuxer: Process AGTM side data"
> 
> This reverts commit cf94ed446320d35c8613ed9b3ffb6e6a61bfcb5f.
> 
> Requires ffmpeg commits 6ba6db4f19 and 7faa6ee2aa, (lavc 62.30.100 and
> lavu 60.30.100), not part of any stable release (as of ffmpeg 8.1).
