From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 31 Dec 2025 13:18:46 +0000
Message-ID: <446307.c3702199639@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3702199639
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > using crowdsec.settings.general.console.tokenFile = <path>
>
> Sorry my bad, the path is `crowdsec.settings.console.tokenFile` :sweat_smile:

Yes I had already corrected that (to be honest I thought I had made the mistake so I didn't report it back here).

CS seems to accept it, it's CS fw bouncer that's not happy.

I have no problem creating an issue as you suggested if you don't want this to get in the way of your current PR getting merged.
