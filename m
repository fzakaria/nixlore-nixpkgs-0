From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsoup_3: run tests by default on linux
Date: Sun, 08 Nov 2026 00:22:07 +0000
Message-ID: <584564.c6714989259@nixpkgs.nixlore.dev>
In-Reply-To: <584564@nixpkgs.nixlore.dev>
References: <584564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584564#issuecomment-6714989259
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! I was meaning to do this for a while now, just haven't gotten around to looking into meson's new `disabledTests` yet. But it seems super straightforward, so that's great!

yeah, it's reeeeally nice to have this now instead of having to `substituteInPlace`/`sed`/patch out of test lists, or whatever other hack. it's some good stuff :3

> I'd like to eventually switch most GNOME packages over to the new pattern, but that's just one of many items on my backlog of potential GNOME cleanup tasks. I wish I had more time to spend on these things.

ain't that a mood >.>
