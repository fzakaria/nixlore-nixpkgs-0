From: "voidlily" <voidlily@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: graphical corruption on unstable
Date: Wed, 25 Nov 2026 21:26:28 +0000
Message-ID: <547568.c7175080295@nixpkgs.nixlore.dev>
In-Reply-To: <547568@nixpkgs.nixlore.dev>
References: <547568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547568#issuecomment-7175080295
X-GitHub-Login: voidlily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No issues here since resetting to default values. On a side note, default values currently appear to be now `gfx.webrender.compositor = true` and `gfx.webrender.compositor.force-enabled = false`, but that hasn't changed anything for me.

Looks like between resetting to upstream, upstream fixes, and default values, we're probably good here.
