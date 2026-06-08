From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapGAppsHook: only wrap out/$outputBin by default
Date: Mon, 08 Jun 2026 14:22:36 +0000
Message-ID: <526688.c4649964129@nixpkgs.nixlore.dev>
In-Reply-To: <526688@nixpkgs.nixlore.dev>
References: <526688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526688#issuecomment-4649964129
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed the preparation function to a direct function call. Tested via `wrapGAppsHook3.tests`, `nixosTests.gnome` and `sysprof` with this PR stacked on master to reduce rebuilds.
