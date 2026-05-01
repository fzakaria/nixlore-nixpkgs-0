From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] siyuan: 3.6.2 -> 3.6.5 (#512241)
Date: Fri, 01 May 2026 15:52:21 +0000
Message-ID: <514603.c4360174189@nixpkgs.nixlore.dev>
In-Reply-To: <514603@nixpkgs.nixlore.dev>
References: <514603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514603#issuecomment-4360174189
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mtul0729 Would you mind backporting the individual commits?
> 
> https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests
> 
> It will resolve the requested change from the bot.

Done, I backported the individual commits and the bot review is now resolved; `nix build .#siyuan --no-link` also passes locally.
