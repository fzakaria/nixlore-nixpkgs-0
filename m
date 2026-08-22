From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.6.8 -> 4.7.2
Date: Sat, 22 Aug 2026 14:35:41 +0000
Message-ID: <554800.c5380937556@nixpkgs.nixlore.dev>
In-Reply-To: <554800@nixpkgs.nixlore.dev>
References: <554800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554800#issuecomment-5380937556
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> create a mastodon-db-migrate one-shot service that runs automatically after mastodon-init-db service

Can you explain more what you mean by this? System activation will restart all changed units anyways, so there wouldn't any difference in downtime. And when switching on boot (e.g. when going to a new NixOS release) it wouldn't make any difference either.

I finally managed to run the migrations against a database dump of a small instance with around 50 active users (300k entries in the accounts table) and it took 7min on my laptop.

That's not nothing, but I would deem it acceptable enough for the average Mastodon instance.
