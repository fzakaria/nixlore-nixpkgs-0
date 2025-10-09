From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tibia-launcher: init at 15.11.34ee73
Date: Thu, 09 Oct 2025 17:21:06 +0000
Message-ID: <440972.rc2417446039@nixpkgs.nixlore.dev>
In-Reply-To: <440972.rc2333768112@nixpkgs.nixlore.dev>
References: <440972@nixpkgs.nixlore.dev> <440972.rc2333768112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440972#discussion_r2417446039
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tibia-launcher/package.nix b/pkgs/by-name/ti/tibia-launcher/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +}:
> +
> +let
> +  pname = "tibia-launcher";
> +  version = "15.11.34ee73";
> +
> +  # TODO: find appropriate flags for curl to avoid getting 403'd
> +  src = requireFile {

Not ideal but one option is using a web archive.org snapshot link, many darwin packages do that and it is reliable if you know how it works.
