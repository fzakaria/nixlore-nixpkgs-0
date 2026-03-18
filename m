From: "paulmiro" <paulmiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyseerr: rename jellyseerr to seerr
Date: Wed, 18 Mar 2026 09:14:59 +0000
Message-ID: <450093.c4080926592@nixpkgs.nixlore.dev>
In-Reply-To: <450093@nixpkgs.nixlore.dev>
References: <450093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450093#issuecomment-4080926592
X-GitHub-Login: paulmiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kevincox 
> We should rename/alias the options not duplicate them

I think either you misunderstood what I meant, or I misunderstood how aliases work.
I intended to make an alias from `services.jellyseerr` to `services.seerr`.
My (perhaps incorrect?) assupmtion was that this alias only works in one direction, so if you set `services.seer.enable`, the value of `services.jellyseerr.enable` would remain `false`.
If this is not the case my suggestion would not work at all.

My main issue with the stateVersion approach remains that new users of the service will still end up with the state directory at `/var/lib/jellyseerr`, which is very confusing.
