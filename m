From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: drop ffmpeg_4
Date: Tue, 24 Nov 2026 23:03:39 +0000
Message-ID: <554358.c7146966029@nixpkgs.nixlore.dev>
In-Reply-To: <554358@nixpkgs.nixlore.dev>
References: <554358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554358#issuecomment-7146966029
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@Naxdy](https://github.com/Naxdy) for mediastreamer2 I found the following issue: [BelledonneCommunications/mediastreamer2#49](https://github.com/BelledonneCommunications/mediastreamer2/issues/49) The patch link there doesn't work, but we can use the patch file from AUR: https://aur.archlinux.org/cgit/aur.git/tree/fix-build-ffmpeg5.patch?h=mediastreamer
> 
> Do you believe this is a viable solution for the moment? We would be stuck on ffmpeg 5 but it would at leas unblock the removal of ffmpeg 4

AFAIK there is no ffmpeg_5? I am looking into it, OpenMandriva have patches for newer ffmpeg versions so we might be able to bump to ffmpeg_8 at least.
