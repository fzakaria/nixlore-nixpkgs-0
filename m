From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] font-manager: fix build issue
Date: Fri, 28 Aug 2026 13:29:31 +0000
Message-ID: <557155.rc3880966515@nixpkgs.nixlore.dev>
In-Reply-To: <557155.patch.0658f7b584ac@nixpkgs.nixlore.dev>
References: <557155@nixpkgs.nixlore.dev> <557155.patch.0658f7b584ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557155#discussion_r3880966515
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/font-manager/package.nix b/pkgs/by-name/fo/font-manager/package.nix
> @@ -41,12 +41,14 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    patches = [
> -    # TODO: drop this patch when updating beyond version 0.9.4
> +    # TODO: drop these patches when updating beyond version 0.9.4

Not quite true, since the new patch is not yet merged.
