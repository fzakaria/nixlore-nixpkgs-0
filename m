From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ohsome-planet: init at 1.1.0
Date: Thu, 14 Aug 2025 06:40:35 +0000
Message-ID: <433363.rc2275628005@nixpkgs.nixlore.dev>
In-Reply-To: <433363.rc2273109588@nixpkgs.nixlore.dev>
References: <433363@nixpkgs.nixlore.dev> <433363.rc2273109588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433363#discussion_r2275628005
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/ohsome-planet/package.nix b/pkgs/by-name/oh/ohsome-planet/package.nix

> Is the issue the verbosity of the comments?

Nope, although they do need to be removed so this derivation is closer to its peers.

> Is the issue that the audience of this package is small at the moment?

I haven't considered that, but you should be fine. There's forty stars in that repository, and the actual user count should be considerably higher.

> Is the issue of the missing sha256?

Yes, because the fact that you haven't gotten the hashes means you've likely not evaluated/built this new package locally on your machine using Nix. My issue isn't that the code was generated using AI, it is that you do not have the knowledge to actually maintain this package for the 25.11 release cycle. (next six months) This is concerning, because we depend on maintainers to test and update their own packages. LLMs cannot do that for you.

This is why I referred you to the manual. I need you to click that [link](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package) again, and read the section named "Quick Start to Adding a Package" very carefully. Nixpkgs is something that requires a certain time investment, and it involves familiarising yourself with Nix and the existing packaging infrastructure. You should look at other derivations using Maven, and understand how they function before trying to add your own package.
