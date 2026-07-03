From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-kiosk: 0.31.0 -> 0.39.3
Date: Fri, 03 Jul 2026 09:21:41 +0000
Message-ID: <537843.c4874721957@nixpkgs.nixlore.dev>
In-Reply-To: <537843@nixpkgs.nixlore.dev>
References: <537843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537843#issuecomment-4874721957
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be possible to also modernize the package in this commit?

You can open a new PR with those changes if you want, let's not increase the scope much further than what the author has currently done. Also I prefer putting that in a new commit to make it easier to review and get higher chances of getting it merged faster.

> Can't we update to the last version that supports v2? Otherwise we would break it for users, right?

Wouldn't this make it harder to backport, how is it currently broken for users?
Edit: sorry for the misunderstanding, I thought we want to bump this package to v2 when it's at v0. All good with this minor downgrade.
