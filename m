From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-warp{,-headless}: fix `updateScript` shell script
Date: Mon, 19 Jan 2026 10:01:40 +0000
Message-ID: <481417.c3767467294@nixpkgs.nixlore.dev>
In-Reply-To: <481417@nixpkgs.nixlore.dev>
References: <481417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481417#issuecomment-3767467294
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for fixing the sort order in `updateScript`!

>that the last segment will always be 0

I also do not know the actual rule for it. But as far as I know, they use `.1` for beta releases and `.0` for stable releases.

- https://developers.cloudflare.com/cloudflare-one/team-and-resources/devices/warp/download-warp/beta-releases/
- https://github.com/cloudflare/cloudflare-docs/tree/92587a9c9daa17b6998b852b0d293fbb70e201db/src/content/warp-releases/linux/beta
- https://github.com/cloudflare/cloudflare-docs/tree/92587a9c9daa17b6998b852b0d293fbb70e201db/src/content/warp-releases/linux/ga
