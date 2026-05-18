From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Mon, 18 May 2026 19:22:58 +0000
Message-ID: <487711.rc3261488712@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc3261476304@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc3261476304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r3261488712
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
> @@ -89,10 +90,13 @@ let
>  
>    get = as: platform: as.${platform.system} or (throw "Unsupported system: ${platform.system}");
>  
> -  common = platform: {
> +  common = finalAttrs: platform: {

Yeah I got it.
