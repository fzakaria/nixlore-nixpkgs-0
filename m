From: "Friendliness" <Friendliness@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elegoo-slicer: init at 1.5.3.5
Date: Wed, 16 Sep 2026 20:34:02 +0000
Message-ID: <561357.rc4030516513@nixpkgs.nixlore.dev>
In-Reply-To: <561357.rc4029500037@nixpkgs.nixlore.dev>
References: <561357@nixpkgs.nixlore.dev> <561357.rc4029500037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561357#discussion_r4030516513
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

Was a bit uncertain on the usual procedure for this so went for the appimage, when building from scratch how do you normally handle the `.desktop` files? 

Can make my own unless there's some standards I should follow?
