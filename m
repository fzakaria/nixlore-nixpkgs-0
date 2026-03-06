From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zammad: 6.5.2 -> 7.0.0
Date: Fri, 06 Mar 2026 13:41:05 +0000
Message-ID: <497156.r3903781333@nixpkgs.nixlore.dev>
In-Reply-To: <497156@nixpkgs.nixlore.dev>
References: <497156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497156#pullrequestreview-3903781333
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes LGTM from what i can tell.

Given that this is a Release with a security fix this should probably be backported to nixos-25.11 :/

At least the mysql removal probably/hopefully has not really much impact given that the zammad module is only supporting the use of postgresql:

https://github.com/NixOS/nixpkgs/blob/fabb8c9deee281e50b1065002c9828f2cf7b2239/nixos/modules/services/development/zammad.nix#L238-L249

But there are of course other changes like the removal of Slack or Twitter which could impact users.

I'll go ahead and add the backport label for now but if there are other proposals on how to deal with this that is of course also good.

Reviewed-by: herbetom <herbetom@users.noreply.github.com>
