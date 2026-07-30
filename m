From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gamdl: init at 3.8.4
Date: Thu, 30 Jul 2026 09:43:49 +0000
Message-ID: <432872.c5129213386@nixpkgs.nixlore.dev>
In-Reply-To: <432872@nixpkgs.nixlore.dev>
References: <432872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432872#issuecomment-5129213386
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the `pywidevine` derivation is also required by `music-assistant` for the `apple_music` provider ( see https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/mu/music-assistant/providers.nix#L16-L17 )

Perhaps the `pywidevine` derivation ought to be merged in on its own so as to satisfy the requirements of different derivations too? In either case, it may well be needed by other derivations too, although I have yet to stumble unto any others.
