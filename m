From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nemorosa: init service
Date: Sun, 04 Jan 2026 22:40:26 +0000
Message-ID: <462968.rc2659978780@nixpkgs.nixlore.dev>
In-Reply-To: <462968.patch.f00abc949432@nixpkgs.nixlore.dev>
References: <462968@nixpkgs.nixlore.dev> <462968.patch.f00abc949432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462968#discussion_r2659978780
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/nemorosa.nix b/nixos/modules/services/torrent/nemorosa.nix
> @@ -0,0 +1,228 @@
> [...]
> +                    How often to run the search job, in [human-readable time strings](https://github.com/KyokoMiki/nemorosa/wiki/Configuration#search_cadence).
> +                  '';
> +                };
> +              };
> +            };
> +          };
> +
> +          downloader = mkOption {

I don't think we need to add this whole submodule, once again let's avoid adding unnecessary options.
