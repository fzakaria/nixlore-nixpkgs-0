From: "nacno-toporiame" <nacno-toporiame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozc: make ibus dependency optional (opt-in)
Date: Mon, 26 Jan 2026 16:33:08 +0000
Message-ID: <483843.c3800522327@nixpkgs.nixlore.dev>
In-Reply-To: <483843@nixpkgs.nixlore.dev>
References: <483843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483843#issuecomment-3800522327
X-GitHub-Login: nacno-toporiame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * Users configuring their system using `(pkgs.)mozc` would obtain a non-ibus version, possibly breaking configurations. As the [NixOS Packages Search](https://search.nixos.org/packages) turns up `ibus-engines.mozc` alone, I expect this scenario to be uncommon.
> 
> The search also doesn't return python3, so I would be careful with that assumption.

I see. In any case it would be a quick fix. Should I document it somewhere?
