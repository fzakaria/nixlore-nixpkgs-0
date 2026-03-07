From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apl387: init at 0-unstable-2025-12-13
Date: Sat, 07 Mar 2026 21:02:19 +0000
Message-ID: <475296.r3909639665@nixpkgs.nixlore.dev>
In-Reply-To: <475296@nixpkgs.nixlore.dev>
References: <475296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475296#pullrequestreview-3909639665
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks fine to me overall. I am curious if we want to have some mechanism for selecting which variants you want, since upstream has so many outputs that just have different font features baked in.

Not blocking since I really have no strong thoughts, but installing them all at once might have confusing effects for eg. font fallbacks, potentially. (I haven't tested this, but it's something to keep in mind)

Still gonna mark approve, but it's something to consider.

Reviewed-by: pancaek <pancaek@users.noreply.github.com>
