From: "rumlenordstroem" <rumlenordstroem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] memos: 0.25.3 -> 0.26.1
Date: Fri, 13 Feb 2026 14:58:41 +0000
Message-ID: <489384.c3897665738@nixpkgs.nixlore.dev>
In-Reply-To: <489384@nixpkgs.nixlore.dev>
References: <489384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489384#issuecomment-3897665738
X-GitHub-Login: rumlenordstroem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree. However I could not get the `checkFlags` option of the `buildGoModule` working, so I disabled all the tests. I tried to work around it but it was very hacky, so I think is was better to leave it like since I think there might be a bug upstream in `buildGoModule`. I saw some other person had a similar [issue](https://github.com/NixOS/nixpkgs/pull/445285#issuecomment-3320426373). I am not sure how to solve it.

I closed the old PR since it would need an update anyway when memos gets updated to 0.26.1.
