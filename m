From: "edoars" <edoars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.evdi: 1.14.15 -> 1.15.0
Date: Mon, 21 Sep 2026 12:02:53 +0000
Message-ID: <555981.c5760166040@nixpkgs.nixlore.dev>
In-Reply-To: <555981@nixpkgs.nixlore.dev>
References: <555981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555981#issuecomment-5760166040
X-GitHub-Login: edoars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think so, yes. 1.14.15 predates Linux 7.2 support, and 26.05 already ships `linux-zen` 7.2.6. The change is confined to evdi itself, which should make it a reasonable backport (together with the follow-up bump to 1.15.1 of #564888). I'm happy to open that PR, or if you'd like to do it, I can help review it.
