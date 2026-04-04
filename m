From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyturn: convert to modular service
Date: Sat, 04 Apr 2026 15:09:12 +0000
Message-ID: <506645.rc3035682018@nixpkgs.nixlore.dev>
In-Reply-To: <506645@nixpkgs.nixlore.dev>
References: <506645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506645#discussion_r3035682018
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easytier/instance-options.nix b/pkgs/by-name/ea/easytier/instance-options.nix
> @@ -0,0 +1,148 @@
> [...]
> +# Used by both the modular service module and the NixOS module.
> +{
> +  lib,
> +  name,
> +  settingsFormat,
> +}:
> +
> +with lib;

is global `with lib` now accepted again?
