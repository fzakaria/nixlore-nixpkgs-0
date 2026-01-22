From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zfs: split man output
Date: Thu, 22 Jan 2026 14:42:42 +0000
Message-ID: <482681.c3784753634@nixpkgs.nixlore.dev>
In-Reply-To: <482681@nixpkgs.nixlore.dev>
References: <482681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482681#issuecomment-3784753634
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be surprised zfs gets a lot of usage where 639KB of extra content is a deal breaker, but I guess it won't hurt to split the man pages out.

I won't block on the unrelated change, but would prefer those to be in separate PRs.
