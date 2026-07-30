From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Nominatim import / replicate / update mechanism
Date: Thu, 30 Jul 2026 08:30:15 +0000
Message-ID: <536923.rc3681197133@nixpkgs.nixlore.dev>
In-Reply-To: <536923.rc3600973552@nixpkgs.nixlore.dev>
References: <536923@nixpkgs.nixlore.dev> <536923.rc3600973552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536923#discussion_r3681197133
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/nominatim.nix b/nixos/modules/services/search/nominatim.nix
> @@ -72,6 +73,89 @@ in
>        };
>      };
>  
> +    maps = lib.mkOption {

It is just a suggestion. It is definitely a blocker for this PR.
