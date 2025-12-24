From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] android-image-kitchen: init at 0-unstable-2025-10-17
Date: Wed, 24 Dec 2025 19:14:54 +0000
Message-ID: <449137.rc2646176564@nixpkgs.nixlore.dev>
In-Reply-To: <449137.patch.a2b7868c4e4c@nixpkgs.nixlore.dev>
References: <449137@nixpkgs.nixlore.dev> <449137.patch.a2b7868c4e4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449137#discussion_r2646176564
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/android-image-kitchen/package.nix b/pkgs/by-name/an/android-image-kitchen/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +      runHook postInstall
> +    '';
> +
> +  meta = {
> +    description = "Unpack & repack Android boot files";
> +    homepage = "https://github.com/SebaUbuntu/AIK-Linux-mirror";
> +    # No license specified in the repository

I see some of these marked as free and others as unfree. Can we make sure to comment why we chose one or the other?
