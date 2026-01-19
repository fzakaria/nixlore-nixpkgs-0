From: "catuhana" <catuhana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-warp{,-headless}: fix `updateScript` shell script
Date: Mon, 19 Jan 2026 11:10:48 +0000
Message-ID: <481417.c3767784371@nixpkgs.nixlore.dev>
In-Reply-To: <481417@nixpkgs.nixlore.dev>
References: <481417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481417#issuecomment-3767784371
X-GitHub-Login: catuhana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

> I also do not know the actual rule for it. But as far as I know, they use `.1` for beta releases and `.0` for stable releases.

I believe it's still a safe bet to include the last segment in the version, which #481432 handled.
