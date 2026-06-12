From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-update: 1.15.1 -> 1.16.0
Date: Fri, 12 Jun 2026 01:10:20 +0000
Message-ID: <530898.c4686442633@nixpkgs.nixlore.dev>
In-Reply-To: <530898@nixpkgs.nixlore.dev>
References: <530898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530898#issuecomment-4686442633
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is going to trigger all the rate limits

It's "capped at 1000 to not hammer the API on repos with huge release counts." And "[t]he cap can be changed with --github-releases-limit" (Mic92/nix-update#613)

So not as much of a concern as if it were uncapped, I think.
