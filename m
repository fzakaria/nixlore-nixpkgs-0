From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vrcvideocacher: init at 2026.4.4
Date: Wed, 25 Mar 2026 14:22:27 +0000
Message-ID: <503358.c4127007002@nixpkgs.nixlore.dev>
In-Reply-To: <503358@nixpkgs.nixlore.dev>
References: <503358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503358#issuecomment-4127007002
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's mostly just shipped alongside it on the release artifacts. One more thing; isn't this supposed to be wrapped with FFmpeg, yt-dlp and deno?
https://github.com/EllyVR/VRCVideoCacher/blob/main/VRCVideoCacher/YTDL/YtdlManager.cs#L32-L46

Would be preferable over letting the manager download it itself.
