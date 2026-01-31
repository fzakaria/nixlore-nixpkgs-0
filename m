From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.bridges is broken
Date: Sat, 31 Jan 2026 02:05:17 +0000
Message-ID: <483785.c3827172560@nixpkgs.nixlore.dev>
In-Reply-To: <483785@nixpkgs.nixlore.dev>
References: <483785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483785#issuecomment-3827172560
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just updated to latest `nixos-unstable` (bfc1b8a4574108ceef22f02bafcf6611380c100d) and I still get the problem after rebooting.

Interestingly, running `gping` on my desktop computer while rebooting the server, clearly showed that the bridge is initially working on boot. Then a few seconds after I have opened my user session it goes down. I fix it with the above `ip` command. It then went down once again about 1 minute later. Same command to restore it, and now it's stabilised.
