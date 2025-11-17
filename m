From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audacity: fails to load ffmpeg
Date: Mon, 17 Nov 2025 19:31:35 +0000
Message-ID: <461596.c3543532588@nixpkgs.nixlore.dev>
In-Reply-To: <461596@nixpkgs.nixlore.dev>
References: <461596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461596#issuecomment-3543532588
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce this by pinning to your unstable commit with `(builtins.getFlake "github:NixOS/nixpkgs/c5ae371f1a6a7fd27823bc500d9390b38c05fa55")` and grabbing audacity from that, but this doesn't seem to happen on my own unstable, which is at rev `ae814fd3904b621d8ab97418f1d0f2eb0d3716f4`. Hopefully that helps anyone trying to bisect this.
