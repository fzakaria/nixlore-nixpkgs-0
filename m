From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Fri, 20 Nov 2026 13:08:02 +0000
Message-ID: <583190.rc4642792768@nixpkgs.nixlore.dev>
In-Reply-To: <583190.patch.dfcd43e0b01b@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.patch.dfcd43e0b01b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4642792768
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum-examples/package.nix b/pkgs/by-name/ma/magnum-examples/package.nix
> @@ -0,0 +1,218 @@
> [...]
> +  # keep-sorted end
> +
> +  # The following examples are currently failing:
> +
> +  # Build fails
> +  # Mutually exclusive with all other plugins, as it needs
> +  # MAGNUM_TARGET_GL=false and MAGNUM_WITH_GL=false
> +  # This should probably be built in another derivation

maybe in passhru.tests then ?
