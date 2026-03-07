From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchtorrent: fix single-file torrents
Date: Sat, 07 Mar 2026 22:18:35 +0000
Message-ID: <497402.r3909925867@nixpkgs.nixlore.dev>
In-Reply-To: <497402@nixpkgs.nixlore.dev>
References: <497402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497402#pullrequestreview-3909925867
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This looks like a good change, thank you! A few comments before I think this is ready to merge, but they're all minor and the fundamental code looks good.

I also don't know of a good and appropriate single-file torrent to use for testing. If we had a backend that supported HTTP-seeded torrents, this would be a lot easier -- setting up a torrent for some random HTTP-seeded file that never has any BitTorrent peers seeding it would be very straightforward -- but I think neither rqbit nor transmission will work with such a torrent :(
