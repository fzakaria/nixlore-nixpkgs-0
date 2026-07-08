From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ares: 1.34.6 -> 1.34.7
Date: Wed, 08 Jul 2026 08:17:06 +0000
Message-ID: <539085.c4912773277@nixpkgs.nixlore.dev>
In-Reply-To: <539085@nixpkgs.nixlore.dev>
References: <539085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539085#issuecomment-4912773277
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Mark parameters in callbacks as const
> 
> I hope we won't see much (compile-time) breakages from that.

We probably will, upstream has released https://github.com/c-ares/c-ares/releases/tag/v1.34.8 12 hours after this was merged to revert a breakage introduced by 1.34.7 (which at least affects nodejs)
