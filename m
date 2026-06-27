From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] nixos/apparmor: fix lsm loading order
Date: Sat, 27 Jun 2026 14:13:44 +0000
Message-ID: <535329.r4585416350@nixpkgs.nixlore.dev>
In-Reply-To: <535329@nixpkgs.nixlore.dev>
References: <535329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535329#pullrequestreview-4585416350
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Since this doesn't touch incus outside the apparmor profile, I think it's safe to proceed. As mentioned this is a niche usage, not well tested/supported, and I didn't see any engagement from the original author of this capability in the master PR.

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
