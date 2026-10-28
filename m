From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lasuite-docs: 5.7.0 -> 6.0.4
Date: Wed, 28 Oct 2026 14:38:45 +0000
Message-ID: <572618.c6471957908@nixpkgs.nixlore.dev>
In-Reply-To: <572618@nixpkgs.nixlore.dev>
References: <572618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572618#issuecomment-6471957908
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilylange @networkException @mweinelt @soyouzpanda would you mind taking a look / testing this?

As mentioned in the diff, the upgrade process requires manual intervention.

Also, there's some open bugs I've found:
* https://github.com/suitenumerique/docs/issues/2819 (applied a patch for yhub server in our packaging)
* https://github.com/suitenumerique/docs/issues/2933, https://github.com/suitenumerique/docs/issues/2931 (not a blocker)
* https://github.com/suitenumerique/docs/issues/2918 <- that's the one making me hesitant to ship this.

WDYT?
