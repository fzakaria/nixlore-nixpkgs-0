From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaak: 2025.1.2 -> 2025.6.1
Date: Wed, 15 Oct 2025 14:40:50 +0000
Message-ID: <452278.rc2432841326@nixpkgs.nixlore.dev>
In-Reply-To: <452278.patch.2cbdeaade8dc@nixpkgs.nixlore.dev>
References: <452278@nixpkgs.nixlore.dev> <452278.patch.2cbdeaade8dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452278#discussion_r2432841326
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
> @@ -95,13 +106,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        ln -s ${protobuf}/include src-tauri/vendored/protoc/include
>      '';
>  
> +  tauriBuildFlags = [

This is what they are using in the CI, if we don't set this it will be complaining about not being able to load the updater plugin
