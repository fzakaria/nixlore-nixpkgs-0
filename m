From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doomrunner: fix postInstall on darwin
Date: Thu, 25 Sep 2025 22:32:52 +0000
Message-ID: <446176.r3269630910@nixpkgs.nixlore.dev>
In-Reply-To: <446176@nixpkgs.nixlore.dev>
References: <446176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446176#pullrequestreview-3269630910
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for your contribution! Changes look good. I don't have a Darwin system, so I can't actually test it. I suppose my only concern is the icon for the app--does it show up on Darwin as expected?

> I am unsure whether this style of checking hostPlatform is optimal so feedback is appreciated.

It's a pretty typical pattern. Don't know if it's ideal, but it's all over nixpkgs.

> I also wonder whether lib.platforms.all is appropriate here

It can be culled down if you think that's better.

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
