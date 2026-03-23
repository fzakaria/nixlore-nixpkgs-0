From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.disnake: fix build
Date: Mon, 23 Mar 2026 20:22:18 +0000
Message-ID: <502421.c4113462327@nixpkgs.nixlore.dev>
In-Reply-To: <502421@nixpkgs.nixlore.dev>
References: <502421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502421#issuecomment-4113462327
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, looks like looptime is broken on darwin, and there's a `DeprecationWarning` that's turned into an error on Python 3.13. That might've caused more problems than it solved. My bad, should've tested on 3.13 as well.
