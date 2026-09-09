From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pangolin-cli: 0.15.1 -> 0.16.0
Date: Wed, 09 Sep 2026 10:47:45 +0000
Message-ID: <555766.c5600603676@nixpkgs.nixlore.dev>
In-Reply-To: <555766@nixpkgs.nixlore.dev>
References: <555766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555766#issuecomment-5600603676
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be possible to merge this update and backport it to release-26.05 as well?
> 
> pangolin-cli on NixOS 26.05 is currently still at 0.8.2, so stable users are several client releases behind upstream. Since the 0.16.0 update builds successfully here and only rebuilds pangolin-cli, a backport release-26.05 would be greatly appreciated

working on it: https://github.com/NixOS/nixpkgs/pull/561543. In the future, you (or anyone else) can also add the `backport: release 26.05` tag to a PR. This will cause the bot to open a PR to the stable release branch to bump the version there too. (this is not done automatically to ensure that no breaking changes get merged)
