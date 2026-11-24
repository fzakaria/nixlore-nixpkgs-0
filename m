From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devin-desktop: 3.14.30819 -> 3.14.30833
Date: Tue, 24 Nov 2026 22:29:04 +0000
Message-ID: <592717.c7146284629@nixpkgs.nixlore.dev>
In-Reply-To: <592717@nixpkgs.nixlore.dev>
References: <592717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592717#issuecomment-7146284629
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mentioned this in the other PR but we did a one-time yank of a bunch of old versions. in normal circumstances we retain versions indefinitely so download links should always work (besides this incident)
> 
> i'm not familiar with when nixpkgs uses archive.org snapshots but lmk if it's still necessary

It's not needed. We query your update API endpoint to get the URLs and then download from you.

We use archive.org when we need a really old release or something like a printer driver that we can't download directly from the manufacturer.
