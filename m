From: "samemrecebi" <samemrecebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citron-emu: init at version 0.12.25
Date: Sat, 24 Jan 2026 15:51:21 +0000
Message-ID: <482846.c3794848677@nixpkgs.nixlore.dev>
In-Reply-To: <482846@nixpkgs.nixlore.dev>
References: <482846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482846#issuecomment-3794848677
X-GitHub-Login: samemrecebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe citron should be safe to distribute with nixpkgs, since they share a similar anti-piracy stance to azahar, and since they have a clearnet download of the source available unlike some of the previous yuzu forks. Nintendo has admitted that emulation is legal, but maintain that anti-circumvention still apply. From my brief research it seems you must provide citron with decryption keys yourself.
> 
> > The first repo is licensed under `GPL-2.0-or-later` while there is no license statement in the second one. This means that work based on them cannot be legally incorporated into nixpkgs.
> 
> Is it okay with you that this derivation is distributed under MIT @simonwjackson and @Zempashi?

I don't think @Zempashi will respond, it seems that he has been inactive in github for a couple of months. Also after some more research is seems like the the both of the flakes are kinda based or at least very similar to [this](https://github.com/liberodark/my-flakes/blob/master/pkgs/citron/package.nix) by @liberodark.
