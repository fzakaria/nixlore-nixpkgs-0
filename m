From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] newsflash: 4.1.4 -> 4.2.1
Date: Mon, 17 Nov 2025 03:22:41 +0000
Message-ID: <462330.c3539800235@nixpkgs.nixlore.dev>
In-Reply-To: <462330@nixpkgs.nixlore.dev>
References: <462330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462330#issuecomment-3539800235
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That warning only shows if you don't have `services.gnome.at-spi2-core` enabled, but isn't necessary for running the application.

It looks like it's loading the feed fine based on your screenshot, the hacker news feed only includes the comments link, see https://news.ycombinator.com/rss.

Pressing Show Full Content (Shift + C) will try to scrape the contents of the page if you want the full article.
