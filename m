From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [Backport release-25.05] pixi: 0.46.0 -> 0.59.0
Date: Sun, 02 Nov 2025 01:55:13 +0000
Message-ID: <457576.c3477139566@nixpkgs.nixlore.dev>
In-Reply-To: <457576@nixpkgs.nixlore.dev>
References: <457576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457576#issuecomment-3477139566
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we only pull the dependency bump?

No, https://github.com/prefix-dev/pixi/commit/66efc2b35f2b375444d69355af96b2f8d509b6a1.patch won't apply.

> Can we craft a patch?

I dunno, maybe? I can run `cargo update` for the this, and the other thing that `cargo audit` tells me are vulnerable (not including tracing-subscriber, which was not updated by upstream in prefix-dev/pixi#4491). But there are also packages that are unmaintained or yanked, and those can't be removed without updating, I think.
