From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Migrate from fuse (2.x) to fuse3 (3.x)
Date: Mon, 17 Aug 2026 21:31:16 +0000
Message-ID: <526161.c5320498117@nixpkgs.nixlore.dev>
In-Reply-To: <526161@nixpkgs.nixlore.dev>
References: <526161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526161#issuecomment-5320498117
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, all true. Though I now realize that appimage-run extracts the AppImage, so fuse2 may not need to be setup as long as the binfmt is enabled.

I'm not sure if libfuse2 hard-codes the location of fusermount, or if it simply uses `$PATH` -- if it's the latter then a non-setuid helper that immediately calls the setuid fusermount3 could work.
