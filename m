From: "catuhana" <catuhana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-warp{,-headless}: fix `updateScript` shell script
Date: Sun, 18 Jan 2026 20:48:08 +0000
Message-ID: <481417.c3765729701@nixpkgs.nixlore.dev>
In-Reply-To: <481417@nixpkgs.nixlore.dev>
References: <481417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481417#issuecomment-3765729701
X-GitHub-Login: catuhana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about that too. I guess it's an assumption that the last segment will always be `0` (and iirc, it is indeed `0` on every release so far). I don't think that should be the case, though.
