From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: Add option to setup extra domains
Date: Tue, 17 Nov 2026 10:06:02 +0000
Message-ID: <557182.rc4598042483@nixpkgs.nixlore.dev>
In-Reply-To: <557182.rc4570528286@nixpkgs.nixlore.dev>
References: <557182@nixpkgs.nixlore.dev> <557182.rc4570528286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557182#discussion_r4598042483
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -12,6 +12,11 @@ let
>    defaultUser = "paperless";
>    defaultFont = "${pkgs.liberation_ttf}/share/fonts/truetype/LiberationSerif-Regular.ttf";
>  
> +  nginxAliases =

Applied, thanks!
