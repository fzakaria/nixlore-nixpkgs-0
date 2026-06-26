From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringboard: 0.16.2-unstable-2026-05-10 -> 0.17.0
Date: Fri, 26 Jun 2026 10:14:14 +0000
Message-ID: <534905.rc3480688907@nixpkgs.nixlore.dev>
In-Reply-To: <534905.rc3477966998@nixpkgs.nixlore.dev>
References: <534905@nixpkgs.nixlore.dev> <534905.rc3477966998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534905#discussion_r3480688907
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringboard/package.nix b/pkgs/by-name/ri/ringboard/package.nix
> @@ -24,18 +24,16 @@ assert lib.assertOneOf "displayServer" displayServer [
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "ringboard" + lib.optionalString (displayServer == "wayland") "-wayland";
>  
> -  # release version needs nightly, so we use a custom tree, see:
> -  # https://github.com/SUPERCILEX/clipboard-history/issues/22#issuecomment-3676256971
> -  version = "0.16.2-unstable-2026-05-10";
> +  version = "0.17.0";

Done and tested.
