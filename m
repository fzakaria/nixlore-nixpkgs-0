From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Migrate from fuse (2.x) to fuse3 (3.x)
Date: Tue, 18 Aug 2026 13:37:52 +0000
Message-ID: <526161.c5328971245@nixpkgs.nixlore.dev>
In-Reply-To: <526161@nixpkgs.nixlore.dev>
References: <526161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526161#issuecomment-5328971245
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm concerned for the loss of hpe-ltfs, I'm going to spend a few days looking at a way to deal with it.

The issue being that it is targeted at archive media, so losing the ability to read it is… suboptimal.

If the format follows a standard, then it's far less critical, and perhaps we can find an alternate package to retain that functionality.
