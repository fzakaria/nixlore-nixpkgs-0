From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mcp: 1.9.4 -> 1.12.2, and fix dependent packages build failures
Date: Mon, 28 Jul 2025 14:01:02 +0000
Message-ID: <428733.c3127381125@nixpkgs.nixlore.dev>
In-Reply-To: <428733@nixpkgs.nixlore.dev>
References: <428733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428733#issuecomment-3127381125
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also moved over to the finalAttrs approach of doing this, since I liked it better than having a recursive attribute set.

I'm not too keen on having such an unusual layout. I would recommend you to take the same approach as for the other python modules.
Of course, this is a subjective opinion, so feel free to ignore it.

> Also got rid of nix-update-script, since it didn't seem to be doing anything?

Yes, it's not needed for python packages.
