From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: properly skip gettext on musl
Date: Fri, 02 Oct 2026 18:27:37 +0000
Message-ID: <569476.r5395213289@nixpkgs.nixlore.dev>
In-Reply-To: <569476@nixpkgs.nixlore.dev>
References: <569476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569476#pullrequestreview-5395213289
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I was initially a bit alarmed about a musl-only change requiring a change to all builds, but that's going to be in part a result of the order of the patch files changing, and I think the reordering is sensible to keep the packaging code clear.

One meaningful-but-cosmetic change, and one check where I _think_ you've accidentally deleted a couple of lines, but I could just be misunderstanding what's going on.

As you've pointed out, the x86_64-linux-musl builds can't complete anyway, which makes testing this fix somewhat difficult, but other than these two points the change looks good and sensible.
