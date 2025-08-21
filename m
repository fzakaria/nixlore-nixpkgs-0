From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-kms: skip bulk updates
Date: Thu, 21 Aug 2025 23:41:37 +0000
Message-ID: <435709.c3212467426@nixpkgs.nixlore.dev>
In-Reply-To: <435709@nixpkgs.nixlore.dev>
References: <435709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435709#issuecomment-3212467426
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I will also close two similar gitUpdater PRs.
> 
> Why close them? `passthru.updateScript` is still honored by @r-ryantm. You could set `passthru.skipBulkUpdate` in those PRs too

I jumped too soon. That's a much better solution. Thank you.
