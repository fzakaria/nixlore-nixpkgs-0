From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qui: configure via environment variables
Date: Wed, 08 Jul 2026 22:53:51 +0000
Message-ID: <533995.c4919908759@nixpkgs.nixlore.dev>
In-Reply-To: <533995@nixpkgs.nixlore.dev>
References: <533995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533995#issuecomment-4919908759
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I am currently running it on my personal instance and have no issues.

The only minor thing to flag is that the extra options are only load bearing for generating the assertions. And the `databaseDsn` almost always will contain a secret, but in my case it doesn't (because I use a unix socket and peer auth). So that's a tiny bit annoying, but it's also pretty easy to satisfy the assertion with an etc entry, which is what I've been doing.
