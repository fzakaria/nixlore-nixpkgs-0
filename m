From: "pixel-87" <pixel-87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torcs: make it build on hydra, clean up derivation
Date: Thu, 05 Feb 2026 13:53:49 +0000
Message-ID: <487209.c3853816810@nixpkgs.nixlore.dev>
In-Reply-To: <487209@nixpkgs.nixlore.dev>
References: <487209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487209#issuecomment-3853816810
X-GitHub-Login: pixel-87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pr @langsjo! If the `datainstall` target is that complex then lets just stick with your clean up for this pr.

I've built and ran this pr locally and all seems to work fine.

If you can remove the change to the `meta.hydraPlatforms` line I'm happy to approve this review. As noted by @7c6f434c we don't want to bloat the cache with game assets

The split with `datainstall` can be left to another time.
