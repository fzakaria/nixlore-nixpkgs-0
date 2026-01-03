From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: use systemd's LoadCredential for secrets
Date: Sat, 03 Jan 2026 10:04:20 +0000
Message-ID: <474559.c3706941540@nixpkgs.nixlore.dev>
In-Reply-To: <474559@nixpkgs.nixlore.dev>
References: <474559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474559#issuecomment-3706941540
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can understand that. Thank you for still taking the time to review. I would have given it a shot. I implemented it the way I would like to use a module personally.
When I say it adds complexity, I mean that, the more we diverge from simply being able to follow the official documentation, the more we need to understand two different systems.
IMO, the best NixOS modules, are those with simply a `settings` option or `environment` option, and doesn't try to be a source of truth, as it leaves the official docs be that instead.

I agree though that this PR does add complexity in a way by adding yet another way to configure LLDAP. That's a complexity that's already existing unfortunately it lldap itself, but, as you say, we should probably stick to the conf file instead.

I will therefore close this and the other PR.  Anybody who wants to undertake improving the situation using the config file, feel free to do it!
