From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: drop ffmpeg_4
Date: Tue, 24 Nov 2026 12:55:59 +0000
Message-ID: <554358.c7132116182@nixpkgs.nixlore.dev>
In-Reply-To: <554358@nixpkgs.nixlore.dev>
References: <554358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554358#issuecomment-7132116182
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Naxdy for mediastreamer2 I found the following issue:
https://github.com/BelledonneCommunications/mediastreamer2/issues/49
The patch link there doesn't work, but we can use the patch file from AUR:
https://aur.archlinux.org/cgit/aur.git/tree/fix-build-ffmpeg5.patch?h=mediastreamer

Do you believe this is a viable solution for the moment? We would be stuck on ffmpeg 5 but it would at leas unblock the removal of ffmpeg 4
