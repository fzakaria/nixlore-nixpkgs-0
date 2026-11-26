From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: add mail-sender options and service
Date: Thu, 26 Nov 2026 10:53:13 +0000
Message-ID: <589462.c7189969494@nixpkgs.nixlore.dev>
In-Reply-To: <589462@nixpkgs.nixlore.dev>
References: <589462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589462#issuecomment-7189969494
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But for me the next step would be to talk to upstream and see whether they can be nudged into implementing https://github.com/NixOS/nixpkgs/issues/4564)

Did you mean https://github.com/kanidm/kanidm/issues/4564?

> I still would like to have something more RFC 42 style. As mentioned previously i would like to avoid having to change our interface again shortly after and also wouldn't really want two ways to configure it.

That's fair, I was imagining we'd just deprecate the `secretConfigFile` option once upstream implements a solution, but that's probably not the best solution ever.

I'd rather not wait for them to implement something, I suspect mail-sender is not a huge priority for them. So I'd like to just set up something to use in the meantime, (e.g. `envsubst`, which seems to have precedence being used in nixpkgs for this sort of thing) and then just switch over internally once they implement a better option.
