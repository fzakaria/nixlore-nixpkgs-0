From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-inkjet-printer-workforce-840-series: init at 1.0.0
Date: Thu, 14 Aug 2025 00:30:41 +0000
Message-ID: <428670.rc2274924861@nixpkgs.nixlore.dev>
In-Reply-To: <428670.rc2264702009@nixpkgs.nixlore.dev>
References: <428670@nixpkgs.nixlore.dev> <428670.rc2264702009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428670#discussion_r2274924861
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-workforce-840-series/package.nix b/pkgs/by-name/ep/epson-workforce-840-series/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    done
> +
> +    runHook postUnpack
> +  '';
> +
> +  patches = [
> +    ./eps_raster_print-cast.patch
> +    ./include-raster-helper.patch

> Is a comment with the above explanations about the patches in the derivation above the section patches = [...] okay? Or is a comment in the respective .patch file better? I guess it's a matter of taste.

Either is fine; I'd prefer the former since you don't need to leave the `.nix` file to get all of the information needed.

> I am currently unaware of whether and where the patches can be fetched from. Therefore, they are added to the Nixpkgs repository (the same patches are used by the epson-workforce-635-nx625-series package, which is where they come from).

Thankfully git is really good with deduplicating text, so it's fine to copy the patches. (and the comments in that package's `package.nix` file if there are any)
