From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stirling-pdf: 1.3.2 -> 1.5.0
Date: Thu, 20 Nov 2025 07:26:56 +0000
Message-ID: <460781.rc2544670738@nixpkgs.nixlore.dev>
In-Reply-To: <460781.rc2540975597@nixpkgs.nixlore.dev>
References: <460781@nixpkgs.nixlore.dev> <460781.rc2540975597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460781#discussion_r2544670738
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
> @@ -13,24 +12,18 @@ let
> [...]
>    pname = "stirling-pdf";
> -  version = "1.3.2";
> +  version = "1.5.0";
>  
>    src = fetchFromGitHub {
>      owner = "Stirling-Tools";
>      repo = "Stirling-PDF";
>      rev = "v${finalAttrs.version}";

Thanks for the suggestion. Done.
