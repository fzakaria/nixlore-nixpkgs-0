From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] jellyfin-media-player: 1.12.0 -> 2.0.0, build with Qt6, clean up
Date: Wed, 17 Dec 2025 10:02:57 +0000
Message-ID: <471612.r3586945133@nixpkgs.nixlore.dev>
In-Reply-To: <471612@nixpkgs.nixlore.dev>
References: <471612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471612#pullrequestreview-3586945133
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

See rationale of the backport despite this being a major release:

https://github.com/NixOS/nixpkgs/pull/469223#issuecomment-3660470453
https://github.com/NixOS/nixpkgs/pull/469223#issuecomment-3664585089

TL;DR: from my POV, the build can be considered as broken on 25.11. I don't really see the point of keeping the thing broken for an entire release lifecycle.

Waiting for a second opinion also approving this backport to merge that.

I won't merge if others voice disagreement.

Reviewed-by: picnoir <picnoir@users.noreply.github.com>
