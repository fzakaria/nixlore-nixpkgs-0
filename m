From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> 0.12.2
Date: Sun, 04 Jan 2026 12:35:10 +0000
Message-ID: <428369.c3708049064@nixpkgs.nixlore.dev>
In-Reply-To: <428369@nixpkgs.nixlore.dev>
References: <428369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428369#issuecomment-3708049064
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nagisa what are your thoughts on this?

I'm unfortunately not a committer so my decision making powers here are quite limited :( I personally don't consider devendoring to be blocking or even desirable: this is a development tool that both does not deal with 3rd party input usually so security isn't really much of a concern. At the same time using a different version of a library than intended by the author makes it more difficult to report issues upstream.

At the same time libzstd and similar feel like they have little purpose being vendored (or rebuilt an extra time,) so having foundationalish libraries like these devendored would be pretty nice.
