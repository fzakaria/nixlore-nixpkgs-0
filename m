From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: enable libudev support in userspace
Date: Wed, 11 Nov 2026 22:18:15 +0000
Message-ID: <578121.c6808405788@nixpkgs.nixlore.dev>
In-Reply-To: <578121@nixpkgs.nixlore.dev>
References: <578121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578121#issuecomment-6808405788
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does this mean that any system running zfs from nixpkgs, but not running udev will fail here?

I think it may. I'm tempted to revert this PR. Modifying the amazon image builder as https://github.com/NixOS/nixpkgs/pull/586737 does is just fixing it for the in-tree udev available consumers.
