From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] annot: init at 0.19.0
Date: Thu, 06 Aug 2026 09:45:41 +0000
Message-ID: <520338.rc3727664820@nixpkgs.nixlore.dev>
In-Reply-To: <520338.rc3720285817@nixpkgs.nixlore.dev>
References: <520338@nixpkgs.nixlore.dev> <520338.rc3720285817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520338#discussion_r3727664820
X-GitHub-Login: dwt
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

then maybe 'text files'? My intention was to transport that it does not support reviewing image / pdf or other non text files.
