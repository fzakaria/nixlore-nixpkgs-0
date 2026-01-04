From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Equibop: Corrupt desktop icon on Plasma Desktop
Date: Sun, 04 Jan 2026 18:55:13 +0000
Message-ID: <453095.c3708333046@nixpkgs.nixlore.dev>
In-Reply-To: <453095@nixpkgs.nixlore.dev>
References: <453095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453095#issuecomment-3708333046
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've established that there's a bug. Issue is, I'm not interested in fixing it. However, if anyone is interested in investigating the issue I would recommend:

1. Checking the desktop file (likely named `Equibop.desktop`) and the path for the icon
2. Reviewing the derivation, and looking at how the desktop item is constructed and installed
3. Whether the icon is correct, or if upstream uses a different icon

If it's a trivial issue like the image pointing at a different image (which causes the "corruption") it should be a trivial fix, and someone can make a PR. If the icon path looks normal, but the icon is *still* corrupted the issue is more complicated. Either way, I want the record to show that I (the only maintainer of the Equibop package) am not interested in investigating this issue. Anyone is welcome to take over.
