From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nemorosa: init service
Date: Sun, 04 Jan 2026 22:37:29 +0000
Message-ID: <462968.rc2659977393@nixpkgs.nixlore.dev>
In-Reply-To: <462968.patch.f00abc949432@nixpkgs.nixlore.dev>
References: <462968@nixpkgs.nixlore.dev> <462968.patch.f00abc949432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462968#discussion_r2659977393
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/nemorosa.nix b/nixos/modules/services/torrent/nemorosa.nix
> @@ -0,0 +1,228 @@
> [...]
> +                    If link_type is hardlink, these must be on the same volume as the data.
> +                  '';
> +                };
> +              };
> +            };
> +          };
> +
> +          server = mkOption {

I understand having default `host`/`port`,  but not the other options in this submodule. Given that it is freeform, let's not add too many options.
