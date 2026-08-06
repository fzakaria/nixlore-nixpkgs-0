From: "justunsix" <justunsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Thu, 06 Aug 2026 15:11:31 +0000
Message-ID: <442904.c5206714080@nixpkgs.nixlore.dev>
In-Reply-To: <442904@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#issuecomment-5206714080
X-GitHub-Login: justunsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 2. On certain networks, Portmaster will report "Device is offline" and refuse to resolve anything, even though everything works fine when I stop Portmaster. Not sure if this is an issue just on NixOS, or in upstream. Have yet to try it on another distro.
> 
> Haven't had that issue (yet) personally, might it be DNS related or maybe have something to do with captive portals? I think Portmaster checks for some domain (online-check.safing.io) and if doesn't reach that it says it's offline afaik

Agreed. I believe it's portmaster itself as:

- There are [couple issues in safing/portmaster on GitHub](https://github.com/safing/portmaster/issues?q=is%3Aissue%20%22Device%20is%20offline%22) describing the "Device is offline" message related to network connectivity on Linux and Windows, with some on public wifi
- I used portmaster 2.x on Ubuntu most of 2026 and occasionally got the message when on WIFI possibly due to something on the system interfering with the connection like VPN or WIFI temporarily unavailable. Restarting the WIFI connection usually resolved it.
