From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glaze: disable SSL support by default, drop stale interop option
Date: Mon, 20 Jul 2026 22:11:16 +0000
Message-ID: <542366.c5027774288@nixpkgs.nixlore.dev>
In-Reply-To: <542366@nixpkgs.nixlore.dev>
References: <542366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542366#issuecomment-5027774288
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the assisted-by line needs to be on the commits rather than the PR message for the bot to accept it. See https://github.com/NixOS/nixpkgs/blob/f41c9ffaf853d4ad778fa63e04e07e1604da94d0/ci/github-script/bot.js#L401 (although imo this should be changed to also consider the PR description and to be manually overridable).
