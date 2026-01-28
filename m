From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/websurfx: init module
Date: Wed, 28 Jan 2026 13:14:51 +0000
Message-ID: <471684.c3811247061@nixpkgs.nixlore.dev>
In-Reply-To: <471684@nixpkgs.nixlore.dev>
References: <471684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471684#issuecomment-3811247061
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The config.lua file gets modified by `services.websurfx.settings`.

The nginx part only creates a reverse proxy to the port.
Yes, you don't need the nginx option if you just want to start the webserver. I added this, so you can type in "your.domain.tld" instead of opening the port in the firewall and typing in "domain.tld:port".

I hope this makes sense. It's the same way that I use for all the webservices.
It's kinda similar so the weblate or invidious modules, but they used sockets instead of local ports.

Maybe it shouldn't be here in nixpkgs but my local config? I thought that it might be useful (see https://github.com/NixOS/nixpkgs/pull/471684#discussion_r2701178999). I can remove it again if you want.
