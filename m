From: "Sighery" <Sighery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing-relay: Support private relays
Date: Sun, 02 Aug 2026 15:14:34 +0000
Message-ID: <541149.c5158795137@nixpkgs.nixlore.dev>
In-Reply-To: <541149@nixpkgs.nixlore.dev>
References: <541149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541149#issuecomment-5158795137
X-GitHub-Login: Sighery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the following happen to work in this case and is it appropriate to use it in this case: `@NixOS/nixpkgs-merge-bot merge`?

I'm not a maintainer of any Nixpkgs stuff, and I've never used the bot, but I found [this piece of documentation](https://github.com/NixOS/nixpkgs/blob/master/ci/README.md#merge-bot-constraints) regarding the bot constraints, and it'd for sure fail the requirement of "PR only touches files of packages located under `pkgs/by-name/*`". Maybe some of the others too.

I think you two as maintainers of the package can try to run it, and I assume it will give an explanation on why it fails if it does.
