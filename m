From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] python2Packages: nuke down to 4 packages
Date: Wed, 14 Jan 2026 23:40:50 +0000
Message-ID: <479971.rc2692451500@nixpkgs.nixlore.dev>
In-Reply-To: <479971.patch.7ca75c48113e@nixpkgs.nixlore.dev>
References: <479971@nixpkgs.nixlore.dev> <479971.patch.7ca75c48113e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479971#discussion_r2692451500
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -74,6 +74,7 @@ mapAliases {
>    atsim_potentials = throw "'atsim_potentials' has been renamed to/replaced by 'atsim-potentials'"; # Converted to throw 2025-10-29
>    autotrash = throw "'autotrash' has been renamed to/replaced by 'super.pkgs.autotrash'"; # Converted to throw 2025-10-29
>    Babel = throw "'Babel' has been renamed to/replaced by 'babel'"; # Converted to throw 2025-10-29
> +  backports-functools-lru-cache = throw "'backports-functools-lru-cache' has been removed from nixpkgs"; # Added 2026-01-14

Add a reason like lack of python3 support or upstream maintainance?
