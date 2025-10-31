From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prefer-remote-fetch: use override instead of knowledge of build helper internals
Date: Fri, 31 Oct 2025 19:08:56 +0000
Message-ID: <457313.c3474546161@nixpkgs.nixlore.dev>
In-Reply-To: <457313@nixpkgs.nixlore.dev>
References: <457313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457313#issuecomment-3474546161
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, for sure, no objection to making these less hacky. I am just wondering if the better (but less conservative, so longer‐term) approach, rather than introducing public API to all our fetchers, would be to drop `preferLocalBuild = true;` from them entirely – in other words, to apply the overlay for everyone.
