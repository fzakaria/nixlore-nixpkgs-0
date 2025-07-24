From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Thu, 24 Jul 2025 15:10:31 +0000
Message-ID: <428076.c3113849150@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3113849150
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It’s unfortunate that 2.18 is no longer in Nixpkgs so we can’t use it directly for eval checks, but since we check parsing against Lix already it seems sensible to me to use it for baseline eval checks too, and in any case having a CI baseline that gets security patches seems like a good idea.

To be clear: We only do eval with Nix 2.29 right now. We do parse checks with Nix 2.3, 2.29 and Lix.

Do I understand correctly, that you're suggesting to just remove Nix 2.3 from that, and only do parse checks with 2.29 and Lix?

Aka: Do we consider Lix to still reflect "2.18", even if it advances?

> The PR title is inaccurate.

This was written while I still assumed Lix to be something like 2.91.x, in which case it would have been accurate. I'm still not sure how to deal with the above.
