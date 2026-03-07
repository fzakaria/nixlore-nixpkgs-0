From: "mryel00" <mryel00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] pihole-ftl: fix build
Date: Sat, 07 Mar 2026 22:17:55 +0000
Message-ID: <496654.c4017520775@nixpkgs.nixlore.dev>
In-Reply-To: <496654@nixpkgs.nixlore.dev>
References: <496654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496654#issuecomment-4017520775
X-GitHub-Login: mryel00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this update will most likely break pihole installations. 
I just updated my `unstable-small` setup and I get errors like mentioned in this thread:
https://discourse.pi-hole.net/t/database-not-available-on-2-separate-installations/84457

On nixpkgs unstable there is still pihole 6.1, therefore I assume version incompatabilities.

I suggest to also backport pihole-web 6.4.1 and wait for a pihole 6.4 update PR+backport, before backporting only pihole-ftl 6.4.1 to stable 25.11.
