From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.207.4 -> 0.208.4
Date: Thu, 16 Oct 2025 19:13:10 +0000
Message-ID: <452633.rc2437190260@nixpkgs.nixlore.dev>
In-Reply-To: <452633.patch.8402dd94b648@nixpkgs.nixlore.dev>
References: <452633@nixpkgs.nixlore.dev> <452633.patch.8402dd94b648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452633#discussion_r2437190260
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -143,7 +134,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      rm -r $out/git/*/candle-book/
>    '';
>  
> -  cargoHash = "sha256-jv8ytsttXFG5VlFWI885zLJsZn8rFkiFdPhUvNKOwpY=";
> +  #cargoHash = "sha256-M7IXbCx+gCjL5uATItkkeC3KfFl2trDm4nAappiP8FE=";

Remove this commented out line
