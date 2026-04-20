From: "staslyakhov" <staslyakhov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec1,chipsec: archive chipsec1; chipsec 1.13.20 -> 2.0.2
Date: Mon, 20 Apr 2026 00:24:58 +0000
Message-ID: <510210.c4277180137@nixpkgs.nixlore.dev>
In-Reply-To: <510210@nixpkgs.nixlore.dev>
References: <510210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510210#issuecomment-4277180137
X-GitHub-Login: staslyakhov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We still want to preserve chipsec1 since support of some older platforms is dropped in chipsec2.
> 
> What's the maintenance plan for this?

The chipsec folks indicated that they plan to provide "urgent fixes" for chipsec1, as they still recommend it be used for older platform support. As soon as builds start breaking, I'd work with them to see if they're willing to fix it. If not, I think it will be time to drop the package.

For now I think it's still useful: both because of the older platform support and because chipsec2 just went out of "pre-release" state and is less mature.
