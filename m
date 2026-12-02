From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/steam: add option to isolate game audio for game recording
Date: Wed, 02 Dec 2026 15:40:02 +0000
Message-ID: <596655.c7350715346@nixpkgs.nixlore.dev>
In-Reply-To: <596655@nixpkgs.nixlore.dev>
References: <596655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596655#issuecomment-7350715346
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're willing to hear me out, I'd like to argue its place in the Steam module.

My reasoning for including it here is that it specifically targets a Steam feature (game recording). It isn't exactly the same as other similar options (e.g. `remotePlay`, `localNetworkGameTransfers`, `extest`), but I think it's close enough to fall into the same category. Additionally, this is a very useful feature for users of Steam game recording, and I think having it under a separate option would make it difficult to find and possibly leave some NixOS users unaware of its existence.

Less important but still relevant: I think it's small enough in scope that a dedicated module could be overkill.

You're the maintainer, so if you don't feel like changing your mind that's totally fine. I think hearing from the other maintainers would be worthwhile, though.

If we ultimately decide on a dedicated module, I will just edit this PR.
