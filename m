From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] python2Packages: nuke down to 4 packages
Date: Wed, 14 Jan 2026 23:29:12 +0000
Message-ID: <479971.rc2692425848@nixpkgs.nixlore.dev>
In-Reply-To: <479971.patch.7ca75c48113e@nixpkgs.nixlore.dev>
References: <479971@nixpkgs.nixlore.dev> <479971.patch.7ca75c48113e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479971#discussion_r2692425848
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -340,6 +340,7 @@ mapAliases {
>    pygame_sdl2 = throw "'pygame_sdl2' has been renamed to/replaced by 'pygame-sdl2'"; # Converted to throw 2025-10-29
>    PyGithub = throw "'PyGithub' has been renamed to/replaced by 'pygithub'"; # Converted to throw 2025-10-29
>    pygls_2 = pygls; # added 2026-01-05
> +  pygtk = throw "pygtk has been removed because it was not support by python3"; # Added 2026-01-14

typo: support -> supported
