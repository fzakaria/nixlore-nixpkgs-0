From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sebaubuntu-libs: init at 1.5.0-unstable-2025-07-25
Date: Mon, 06 Oct 2025 18:38:40 +0000
Message-ID: <433029.rc2407913558@nixpkgs.nixlore.dev>
In-Reply-To: <433029.patch.672648618953@nixpkgs.nixlore.dev>
References: <433029@nixpkgs.nixlore.dev> <433029.patch.672648618953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433029#discussion_r2407913558
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/android-image-kitchen/package.nix b/pkgs/by-name/an/android-image-kitchen/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +      "runHook postInstall"
> +    ];
> +
> +  meta = {
> +    description = "Unpack & repack Android boot files";
> +    homepage = "https://github.com/SebaUbuntu/AIK-Linux-mirror";
> +    license = lib.licenses.unfree;
> +    platforms = lib.platforms.linux;

This `platforms` is inaccurate as it includes some unsupported archetectures and does not include darwin.
