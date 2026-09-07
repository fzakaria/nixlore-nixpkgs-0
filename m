From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] yaziPlugins: detect updates by directory; update
Date: Mon, 07 Sep 2026 16:15:23 +0000
Message-ID: <560797.c5573294859@nixpkgs.nixlore.dev>
In-Reply-To: <560797@nixpkgs.nixlore.dev>
References: <560797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560797#issuecomment-5573294859
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, I just realized it's bumping all of `yazi-rs/plugins` to the same date/revision regardless of changes in that plugin. These are unique plugins with their own code. I wrote it before to not update a plugin if it contained no actual code changes so the revisions reflected the latest for that actual plugin.

Actually, that’s not the case; they all appear to have been updated to the same revision because the `LICENSE` file in each plugin was updated in the same—and currently latest—commit.
