From: "samunemeth" <samunemeth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lightdm: fix option type validation
Date: Sat, 01 Nov 2025 11:32:41 +0000
Message-ID: <457271.rc2483678022@nixpkgs.nixlore.dev>
In-Reply-To: <457271.rc2483480485@nixpkgs.nixlore.dev>
References: <457271@nixpkgs.nixlore.dev> <457271.rc2483480485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457271#discussion_r2483678022
X-GitHub-Login: samunemeth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
> @@ -156,7 +156,7 @@ in
>        };
>  
>        background = mkOption {
> -        type = types.either types.path (types.strMatching "^#[0-9]{6}$");
> +        type = types.either types.path (types.strMatching "^#[0-9A-F]{6}$");

Good point, I will try if that also works as soon as I have time! Thank you for the suggestion.
