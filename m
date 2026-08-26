From: "Havunen" <Havunen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitcomet: clean up expression and add longDescription
Date: Wed, 26 Aug 2026 07:30:34 +0000
Message-ID: <556616.rc3860548750@nixpkgs.nixlore.dev>
In-Reply-To: <556616.rc3859737453@nixpkgs.nixlore.dev>
References: <556616@nixpkgs.nixlore.dev> <556616.rc3859737453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556616#discussion_r3860548750
X-GitHub-Login: Havunen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitcomet/package.nix b/pkgs/by-name/gi/gitcomet/package.nix
> @@ -34,8 +33,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    cargoHash = "sha256-L/UXaXC1zymbNfv7SGmOYSvUy/767mAWqL+3jwJwWcE=";
>  
> -  cargoDepsName = finalAttrs.pname;
> -
> +  # Upstream's .cargo/config.toml sets Windows MSVC linkers and
> +  # -Ctarget-cpu=x86-64-v3, which would override nixpkgs' baseline x86_64.

Hey, now that you linked zed and its available here. We could look into how they resolved the graphics API issue
