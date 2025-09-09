From: "c4patino" <c4patino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tibia-launcher: init at 15.11.34ee73
Date: Tue, 09 Sep 2025 14:04:16 +0000
Message-ID: <440972.rc2333768112@nixpkgs.nixlore.dev>
In-Reply-To: <440972.patch.a9181be3786c@nixpkgs.nixlore.dev>
References: <440972@nixpkgs.nixlore.dev> <440972.patch.a9181be3786c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440972#discussion_r2333768112
X-GitHub-Login: c4patino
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

You need to find a versioned URL for this endpoint I believe? Otherwise when they update the executable which is behind this URL the download will _immediately_ fail due to the separate sha256.
