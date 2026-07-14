From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/modular-services: split system-specific config out of `pkgs.<pkg>.services.<service>`
Date: Tue, 14 Jul 2026 06:30:56 +0000
Message-ID: <540863.c4966071623@nixpkgs.nixlore.dev>
In-Reply-To: <540863@nixpkgs.nixlore.dev>
References: <540863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540863#issuecomment-4966071623
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260714063056._XkyffhlpK9snvHyVhEL_z2FPHK4B0yKpblzuLHyYfc@z>

> a compatibility layer that is implemented in home-manager to translate the systemd definitions into something that home-manager uses

it has had something hacky like that - then i found that our first modular service, ghostunnel, needs caps a user-level service cannot give, rendering this ostensible portability a treacherous promise.

and that's one example of the larger picture: the various systems aren't trivially interchangeable, as people have argued at our tracking issue, and we're probably best off setting proper expectations there, rather than telling people to go read the source and pray it works on their system.
