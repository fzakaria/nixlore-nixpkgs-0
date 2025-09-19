From: "ngysling" <ngysling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-rich-presence-plex: init at version 2.16.0
Date: Fri, 19 Sep 2025 16:58:42 +0000
Message-ID: <444191.rc2363655568@nixpkgs.nixlore.dev>
In-Reply-To: <444191.rc2363472336@nixpkgs.nixlore.dev>
References: <444191@nixpkgs.nixlore.dev> <444191.rc2363472336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444191#discussion_r2363655568
X-GitHub-Login: ngysling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discord-rich-presence-plex/package.nix b/pkgs/by-name/di/discord-rich-presence-plex/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +{
> +  lib,
> +  python3Packages,
> +  python3,
> +  fetchFromGitHub,
> +  makeWrapper,
> +}:
> +# https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-function

Notes were just for my reference. Should I remove them and squash it into the original commit?
