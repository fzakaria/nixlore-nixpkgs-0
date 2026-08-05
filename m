From: "fraggerfox" <fraggerfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] annot: init at 0.19.0
Date: Wed, 05 Aug 2026 12:09:09 +0000
Message-ID: <520338.rc3720417863@nixpkgs.nixlore.dev>
In-Reply-To: <520338.rc3720285817@nixpkgs.nixlore.dev>
References: <520338@nixpkgs.nixlore.dev> <520338.rc3720285817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520338#discussion_r3720417863
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/annot/package.nix b/pkgs/by-name/an/annot/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      makeWrapper "$out/Applications/annot.app/Contents/MacOS/annot" "$out/bin/annot"
> +    '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Human-in-the-loop annotation tool for AI workflows";

This is copied from the original description at https://github.com/denolehov/annot

Technically you can also review Documents (MD files, man pages etc) via this tool and it is not restricted to source code alone. It is also one of the major use cases for me.
