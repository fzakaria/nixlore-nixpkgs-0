From: "SebastianStork" <SebastianStork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: Use sensible defaults so that the module does not fail when simply enabling it
Date: Fri, 26 Sep 2025 20:59:10 +0000
Message-ID: <445342.c3340506343@nixpkgs.nixlore.dev>
In-Reply-To: <445342@nixpkgs.nixlore.dev>
References: <445342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445342#issuecomment-3340506343
X-GitHub-Login: SebastianStork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coming back to the question of defaults: I think it's fine to follow upstream on this but it could also be a good idea to follow the lead of other modules. I have observed that usually only things declaratively managed by nix get put in `/etc` and everything else (essentially "state") gets put in `/var/lib`. This would also make the lives easier for people who want to backup or persist the state.
