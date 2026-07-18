From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Sat, 18 Jul 2026 11:34:09 +0000
Message-ID: <487367.c5011096416@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#issuecomment-5011096416
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to let you know, I'm working on it and making good progress. I already implemented my proposed usage of `types.attrTag` for the webserver configuration and really like the outcome. I also added traefik as a webserver option and on top of that I got the netbird-proxy (the new beta Reverse Proxy) component configured and running. It's not yet polished enough to be published and it probably will take some more hours of work, but I'm getting there.

I'll do incremental PRs for easy reviewability. So first doing a polished version of the current PR state. Then do another PR for implementing traefik on top. Also for traefik we might wait on #490985. And then the proxy module in another separate PR.

In another PR Caddy could also be added, as it's the third wesberver option that upstream netbird supports, if there's a need for it. For my setup I don't need it.
