From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces-scripted: start network-addresses-lo at boot
Date: Tue, 10 Nov 2026 21:56:28 +0000
Message-ID: <586264.c6780327134@nixpkgs.nixlore.dev>
In-Reply-To: <586264@nixpkgs.nixlore.dev>
References: <586264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586264#issuecomment-6780327134
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yep.

@philiptaron it's really not ok to merge so fast a PR for a module that you're not a maintainer of and without explaining anything about what you did to test it (assuming you did). Particularly so for a module that can block the channel if one of the tests fail.

That said, the changes look fine and all the `networking.scripted`, `networking.networkd` and `containers-*` tests are passing (except networking.*.fou which is known broken).
