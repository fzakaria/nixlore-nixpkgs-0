From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.webfakes: fixed build
Date: Tue, 19 Aug 2025 03:53:32 +0000
Message-ID: <434695.rc2283994011@nixpkgs.nixlore.dev>
In-Reply-To: <434695.patch.321a91f18d5c@nixpkgs.nixlore.dev>
References: <434695@nixpkgs.nixlore.dev> <434695.patch.321a91f18d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434695#discussion_r2283994011
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -2737,6 +2737,12 @@ let
>        '';
>      });
>  
> +    webfakes = old.webfakes.overrideAttrs (_: {
> +      preConfigure = ''

postPatch?
