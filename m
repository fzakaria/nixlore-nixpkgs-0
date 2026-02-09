From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harmonia: 2.1.0 -> 3.0.0
Date: Mon, 09 Feb 2026 05:43:27 +0000
Message-ID: <488515.rc2780721207@nixpkgs.nixlore.dev>
In-Reply-To: <488515.patch.b5a97873d917@nixpkgs.nixlore.dev>
References: <488515@nixpkgs.nixlore.dev> <488515.patch.b5a97873d917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488515#discussion_r2780721207
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/harmonia/package.nix b/pkgs/by-name/ha/harmonia/package.nix
> @@ -10,16 +10,16 @@
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "harmonia";
> -  version = "2.1.0";
> +  version = "3.0.0";

This also requires harmonia nixos module changes. We have renamed some options and added a nix-daemon option.
