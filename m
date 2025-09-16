From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Tue, 16 Sep 2025 09:04:10 +0000
Message-ID: <442910.c3296830355@nixpkgs.nixlore.dev>
In-Reply-To: <442910@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#issuecomment-3296830355
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe only have the newest Nextcloud version in pkgs/by-name
> 
> The problem is that Nextcloud only allows upgrading from one major version to the next without skipping one. It can happen that two major Nextcloud versions are released within one NixOS release cycle, leaving everyone who upgrades with an annoying upgrade path. They might need to manually update the used package multiple times, so I don't see a benefit in this.

the nextcloud module can always pin a specific nextcloud version depending on the nixos release version. the nextcloud package in `pkgs/by-name` could be a kind of "meta-package"
