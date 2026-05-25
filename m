From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] flightgear: flightgear: 2024.1.5 -> 2024.1.6-rc1; modernization
Date: Mon, 25 May 2026 20:44:53 +0000
Message-ID: <522052.rc3299891453@nixpkgs.nixlore.dev>
In-Reply-To: <522052.patch.248c01ba5cff@nixpkgs.nixlore.dev>
References: <522052@nixpkgs.nixlore.dev> <522052.patch.248c01ba5cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522052#discussion_r3299891453
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flightgear/package.nix b/pkgs/by-name/fl/flightgear/package.nix
> @@ -127,17 +107,41 @@ stdenv.mkDerivation rec {
> [...]
> +    };
> +  };
>  
>    meta = {
> -    description = "Flight simulator";
> +    description = "A free and highly sophisticated flight simulator";
> +    homepage = "https://www.flightgear.org/";
> +    changelog = "https://wiki.flightgear.org/Changelog";

same here
