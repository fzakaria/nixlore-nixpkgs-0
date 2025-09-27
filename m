From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: Use sensible defaults so that the module does not fail when simply enabling it
Date: Sat, 27 Sep 2025 07:17:27 +0000
Message-ID: <445342.c3341334487@nixpkgs.nixlore.dev>
In-Reply-To: <445342@nixpkgs.nixlore.dev>
References: <445342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445342#issuecomment-3341334487
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also on the side of following what other modules do and keep state in `/var/lib`. Apart from not "suprising" users by doing things differently from other modules, this simplifies life for those who want to do backups or use the [impermanence module](https://github.com/nix-community/impermanence) (like I am), allowing to simply persist/backup `/var/lib` instead of adding specific rules for each service or adding rhe entirity of `/etc` which is composed mostly of generated files, which have no utility of being persisted.
