From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: 8.1.2 -> 9.0
Date: Fri, 07 Aug 2026 15:32:25 +0000
Message-ID: <549284.c5218987759@nixpkgs.nixlore.dev>
In-Reply-To: <549284@nixpkgs.nixlore.dev>
References: <549284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549284#issuecomment-5218987759
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ffmpeg 9 has a known regression on loongarch64. An upstream PR to fix this has been stalled for weeks: https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/23825

But yeah, we could pin to ffmpeg 8 downstream if the staging-next cycle doesn't go well...
