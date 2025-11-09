From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `radarr`, `sonarr`, and `prowlarr` are referencing deprecated name *NzbDrone*
Date: Sun, 09 Nov 2025 20:06:25 +0000
Message-ID: <459421.c3508792319@nixpkgs.nixlore.dev>
In-Reply-To: <459421@nixpkgs.nixlore.dev>
References: <459421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459421#issuecomment-3508792319
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `dataDir` default has been this way for... _checks git blame_ seven years. I've only recently joined the maintainers of the sonarr package and have nothing to do with the module (so far), but yeah, I myself have set it to `dataDir = "/var/lib/sonarr"` in my own config and would be fine using this as the new default for `stateVersion > 25.11`.
