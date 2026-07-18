From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Sat, 18 Jul 2026 17:35:27 +0000
Message-ID: <487367.c5012246072@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#issuecomment-5012246072
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to let you know, I'm working on it and making good progress. I already implemented my proposed usage of `types.attrTag` for the webserver configuration and really like the outcome. 
>I also added traefik as a webserver option and on top of that I got the netbird-proxy (the new beta Reverse Proxy) component configured and running. It's not yet polished enough to be published and it probably will take some more hours of work, but I'm getting there.

When you say traefik as a webserver, do you mean as a proxy? I don't think traefik can actually host content directly, usually that requires a dedicated webserver such as nginx

> Then do another PR for implementing traefik on top. Also for traefik we might wait on #490985. And then the proxy module in another separate PR.

That would be ideal, yes. When the time comes please put any routing configuration under `services.traefik.extraFiles."netbird".settings`,  there will be further documentation on how exactly to do this coming with the PR. Feel free to ping/request my review if you wish.
