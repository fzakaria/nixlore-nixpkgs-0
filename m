From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpi-imager: 2.0.0 -> 2.0.2
Date: Sat, 20 Dec 2025 20:26:02 +0000
Message-ID: <467381.rc2637317593@nixpkgs.nixlore.dev>
In-Reply-To: <467381.rc2637315966@nixpkgs.nixlore.dev>
References: <467381@nixpkgs.nixlore.dev> <467381.rc2637315966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467381#discussion_r2637317593
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpi-imager/package.nix b/pkgs/by-name/rp/rpi-imager/package.nix
> @@ -20,13 +20,13 @@
> [...]
> +  version = "2.0.2";
>  
>    src = fetchFromGitHub {
>      owner = "raspberrypi";
>      repo = "rpi-imager";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-33txlTRRzA1XxuKgWgz1lNIfzIMrPny6wGFHaecy7FY=";
> +    hash = "sha256-QQMxylP2MWpsFAvC62TkbQusj78H+198niIXIxFp0zE=";

Fixed
