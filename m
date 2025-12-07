From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yt-dlp-ejs: 0.3.1 -> 0.3.2
Date: Sun, 07 Dec 2025 20:20:48 +0000
Message-ID: <468490.c3623181490@nixpkgs.nixlore.dev>
In-Reply-To: <468490@nixpkgs.nixlore.dev>
References: <468490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468490#issuecomment-3623181490
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not fetchpatch [yt-dlp/ejs#33](https://github.com/yt-dlp/ejs/pull/33) and [yt-dlp/ejs#35](https://github.com/yt-dlp/ejs/pull/35) ? Than we could already merge this.

I wanted to see how this package can be built since upstream added a compatible lockfile, and share it here. Originally in preparation for the next release.
So if you want it merged now, I ask you to do the required stuff.
Btw these two PRs are the only two commits since the 0.3.1 release, so a fetchpatch of both would result in exactly the same code. So why not use the upstream rev in this case?
