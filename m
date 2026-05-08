From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crab-hole: 0.1.12 -> 0.2.0
Date: Fri, 08 May 2026 13:26:55 +0000
Message-ID: <509370.c4406773961@nixpkgs.nixlore.dev>
In-Reply-To: <509370@nixpkgs.nixlore.dev>
References: <509370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509370#issuecomment-4406773961
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NiklasVousten you can close this PR and open a new one with two commits: one for the package update and one for the NixOS module update. Feel free to ping me for a review.

> I played around in adapting the service file, renaming affected settings, and raising warnings. So something similar to mkRenamedOptionModule, but this would not be applied if the config File option would be used.

If the `configFile` option is used, it’s the user’s responsibility to keep it up to date, so don’t worry about it.
