From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itsycal: 0.15.10 -> 0.15.12
Date: Thu, 23 Apr 2026 18:39:02 +0000
Message-ID: <512761.rc3133001794@nixpkgs.nixlore.dev>
In-Reply-To: <512761.patch.b52547f3e496@nixpkgs.nixlore.dev>
References: <512761@nixpkgs.nixlore.dev> <512761.patch.b52547f3e496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512761#discussion_r3133001794
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itsycal/package.nix b/pkgs/by-name/it/itsycal/package.nix
> @@ -6,18 +6,19 @@
> [...]
> -  version = "0.15.10";
> +  version = "0.15.12";
>  
>    src = fetchzip {
>      url = "https://itsycal.s3.amazonaws.com/Itsycal-${finalAttrs.version}.zip";
> -    hash = "sha256-6+E/4SbRIChJMc2VDMNYongsAWRtcFxtIj6lvTiexrU=";
> +    hash = "sha256-2Xu1ZQnNl0o2/AYOIjxZPDnc0TxMXrqKej7CCZEVV9I=";
> +    stripRoot = false;

needed due to the extra mac-specific files in the zip
