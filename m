From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: nextcloud-setup fails when in maintenance mode
Date: Wed, 28 Oct 2026 13:55:19 +0000
Message-ID: <579589.c6470898635@nixpkgs.nixlore.dev>
In-Reply-To: <579589@nixpkgs.nixlore.dev>
References: <579589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579589#issuecomment-6470898635
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you see the chance for any cases where an active maintenance mode + running nextcloud-setup.service might cause damage

No, because none of the commands will actually succeed as long as the maintenance mode is enabled.

To me all of this looks like intended behavior. If an upgrade left your instance in maintenance mode you need to:
1. Fix the problem
2. Turn of the maintenance mode
3. Restart the nextcloud-setup service

I don't see anything wrong with that.

We definitely don't want to force the instance to leave the maintenance mode.
