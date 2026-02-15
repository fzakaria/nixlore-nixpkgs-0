From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing-multi: init module
Date: Sun, 15 Feb 2026 09:18:14 +0000
Message-ID: <457849.c3903906869@nixpkgs.nixlore.dev>
In-Reply-To: <457849@nixpkgs.nixlore.dev>
References: <457849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457849#issuecomment-3903906869
X-GitHub-Login: kradalby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping by as I also really want this.

> It would be nice if this could replace the existing Syncthing module because this would effectively make the other one obsolete, but since backwards compatibility is a potential issue, I'm not really sure.

I wonder if we could replace the old one, and then have a "alias" where the old config path ends up as "default" so it doesnt break, in a way with `services.syncthing` and `services.syncthings`. I think that is what happened with `github-runners` until they deprecated the singular one. 

> Regarding the declarative configuration of Syncthing itself

I would however argue that this is a must, specially if you are configuring several instances, then this feels more essentials, at least as an opt-out (into manual) as a possibility. 

I would be keen to get something like this in, and could help, but would be nice to have some maintainers chime in to see if there is a general agreement of the approach?
