From: "neon-mmd" <neon-mmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/websurfx: init module
Date: Wed, 28 Jan 2026 16:04:09 +0000
Message-ID: <471684.c3812187384@nixpkgs.nixlore.dev>
In-Reply-To: <471684@nixpkgs.nixlore.dev>
References: <471684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471684#issuecomment-3812187384
X-GitHub-Login: neon-mmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The config.lua file gets modified by `services.websurfx.settings`.
> 
> The nginx part only creates a reverse proxy to the port. Yes, you don't need the nginx option if you just want to start the webserver. I added this, so you can type in "your.domain.tld" instead of opening the port in the firewall and typing in "domain.tld:port".

Ah ok I see. 😅 
I think it is a good addition, it will be a bit life changing I guess. I appreciate it but the only issue is that if anyone wants to setup lets say https proxy after that or lets another type of proxy server or like a load balancer (for some reason lets say) then it will get a lot more messy. You know what I mean. 😉 

> I hope this makes sense. It's the same way that I use for all the webservices. It's kinda similar so the weblate or invidious modules, but they used sockets instead of local ports.
> 
> Maybe it shouldn't be here in nixpkgs but my local config? I thought that it might be useful (see [#471684 (comment)](https://github.com/NixOS/nixpkgs/pull/471684#discussion_r2701178999)). I can remove it again if you want.

Yes, removing it will be the best option as I explained above. 🙂
