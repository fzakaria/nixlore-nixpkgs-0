From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] calamares: 3.3.13 -> 3.4.0, qt6-ize, clean up
Date: Thu, 07 Aug 2025 15:49:47 +0000
Message-ID: <430636.rc2260745884@nixpkgs.nixlore.dev>
In-Reply-To: <430636.rc2260712954@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev> <430636.rc2260712954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636#discussion_r2260745884
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/config/settings.conf b/pkgs/by-name/ca/calamares-nixos-extensions/src/config/settings.conf
> @@ -87,7 +87,7 @@ modules-search: [ local, /run/current-system/sw/lib/calamares/modules ]
>  # YAML: list of maps of string:string key-value pairs.
>  instances:
>  - id:       unfree
> -  module:   packagechooserq
> +  module:   notesqml

packagechooserq is not customizable like this without patching.
