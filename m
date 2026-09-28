From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: run the pytest suite as a NixOS VM test
Date: Mon, 28 Sep 2026 21:27:19 +0000
Message-ID: <567691.c5879008279@nixpkgs.nixlore.dev>
In-Reply-To: <567691@nixpkgs.nixlore.dev>
References: <567691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567691#issuecomment-5879008279
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If its nspawn, it'll be from the host, right? And so we'd need to make the nspawn container inherit some kind of privileged environment, including `/dev/fuse`.

I can have a look (The AI agent I originally utilized partially for this PR says its not possible with containers due to `/dev/fuse` being unavailable, but I suspect this is incorrect), I'm just not sure its possible.
