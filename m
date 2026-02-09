From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent hardening changes to `wpa_supplicant` affecting private wifi connections
Date: Mon, 09 Feb 2026 22:53:31 +0000
Message-ID: <488770.c3874291950@nixpkgs.nixlore.dev>
In-Reply-To: <488770@nixpkgs.nixlore.dev>
References: <488770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488770#issuecomment-3874291950
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just brought myself up-to-date on the discussions in the PR itself: https://github.com/NixOS/nixpkgs/pull/427528

I'm overall happy with the change, and while it was an unexpected problem to deal with, the solution in my case isn't particularly difficult. I'll just move my certificates into `/etc/wpa_supplicant` and everything works as normal.

Closing as there really isn't an issue here, just my lack of awareness around the change due to a busy life and not keeping up with things.
