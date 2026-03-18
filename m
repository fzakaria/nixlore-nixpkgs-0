From: "james7132" <james7132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: Add environmentFiles option
Date: Wed, 18 Mar 2026 06:17:51 +0000
Message-ID: <500670.c4080034974@nixpkgs.nixlore.dev>
In-Reply-To: <500670@nixpkgs.nixlore.dev>
References: <500670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500670#issuecomment-4080034974
X-GitHub-Login: james7132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's nothing to implement, just do what I did in your personal config

Very well. I'll just go ahead and do that. It just does not seem that obvious to new users, myself included. It's not mentioned in any way on [the wiki](https://wiki.nixos.org/wiki/Grafana), and reading the grafana.nix file doesn't suggest that this is the obvious way to approach this.

> Using LoadCredential in one's config is already pretty common and established. I don't think there are NixOS specific docs about why LoadCredential is preferred, but there are on the systemd website.

Good to know. Should the other services that are using this pattern then be updated to remove that option then? They're otherwise encouraging that kind of configuration. Or should this be evaluated depending on what the upstream supports?
