From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npm-cache-prefetch: allow to fetch multiple lock files into single cache
Date: Sat, 25 Jul 2026 20:22:59 +0000
Message-ID: <545734.r4780092162@nixpkgs.nixlore.dev>
In-Reply-To: <545734@nixpkgs.nixlore.dev>
References: <545734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545734#pullrequestreview-4780092162
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned above, a clanker wrote this. Also, I'm not super knowledgeable with rust. However, apart from the likely superfluous locking, the diff looks plausible to me.

I'll probably do another iteration, either removing the lock or transforming it into a file lock such that multiple prefetcher instances can be run in parallel.
