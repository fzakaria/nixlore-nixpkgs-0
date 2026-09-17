From: "Friendliness" <Friendliness@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elegoo-slicer: init at 1.5.3.5
Date: Thu, 17 Sep 2026 07:45:12 +0000
Message-ID: <561357.rc4034370358@nixpkgs.nixlore.dev>
In-Reply-To: <561357.rc4029500037@nixpkgs.nixlore.dev>
References: <561357@nixpkgs.nixlore.dev> <561357.rc4029500037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561357#discussion_r4034370358
X-GitHub-Login: Friendliness
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elegoo-slicer/package.nix b/pkgs/by-name/el/elegoo-slicer/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +}:
> +
> +let
> +  pname = "elegoo-slicer";
> +  version = "1.5.3.5";
> +
> +  src = fetchurl {
> +    url = "https://github.com/elegooofficial/ElegooSlicer/releases/download/v${version}/ElegooSlicer_Linux_V${version}.AppImage";

Alright thanks! I checked how Orcaslicer builds from source and it seems there's a bunch of patches and a lot more to it than I had hoped, so that'll be something for when I'm not as busy.
