From: "WitteShadovv" <WitteShadovv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Wed, 05 Aug 2026 14:47:27 +0000
Message-ID: <442904.c5193296914@nixpkgs.nixlore.dev>
In-Reply-To: <442904@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#issuecomment-5193296914
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2. On certain networks, Portmaster will report "Device is offline" and refuse to resolve anything, even though everything works fine when I stop Portmaster. Not sure if this is an issue just on NixOS, or in upstream. Have yet to try it on another distro.

Haven't had that issue (yet) personally, might it be DNS related or maybe have something to do with captive portals? I think Portmaster checks for some domain (online-check.safing.io) and if doesn't reach that it says it's offline afaik
