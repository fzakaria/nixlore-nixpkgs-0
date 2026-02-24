From: "felixdorn" <felixdorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] package-version-server: 0.0.7 -> 0.0.10
Date: Tue, 24 Feb 2026 13:07:04 +0000
Message-ID: <488506.rc2847024605@nixpkgs.nixlore.dev>
In-Reply-To: <488506.rc2779953688@nixpkgs.nixlore.dev>
References: <488506@nixpkgs.nixlore.dev> <488506.rc2779953688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488506#discussion_r2847024605
X-GitHub-Login: felixdorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/package-version-server/package.nix b/pkgs/by-name/pa/package-version-server/package.nix
> @@ -28,7 +28,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      updateScript = nix-update-script { };
>    };
>  
> -  doCheck = lib.versionAtLeast finalAttrs.version "0.0.8";
> +  # Needs https://github.com/zed-industries/package-version-server/pull/2 to be merged
> +  doCheck = lib.versionAtLeast finalAttrs.version "0.0.11";

Yes. I have a preference to convey the maximum amount of information, but I'd be fine if you feel strongly about this.
