From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] yaziPlugins: detect updates by directory; update
Date: Mon, 07 Sep 2026 15:34:06 +0000
Message-ID: <560797.c5572865298@nixpkgs.nixlore.dev>
In-Reply-To: <560797@nixpkgs.nixlore.dev>
References: <560797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560797#issuecomment-5572865298
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I just realized it's bumping all of `yazi-rs/plugins` to the same date/revision regardless of changes in that plugin. These are unique plugins with their own code. I wrote it before to not update a plugin if it contained no actual code changes so the revisions reflected the latest for that actual plugin.
