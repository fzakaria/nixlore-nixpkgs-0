From: "findus" <findus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oven-media-engine: 0.17.1-> 0.20.5
Date: Sat, 27 Jun 2026 06:47:23 +0000
Message-ID: <534977.rc3485488990@nixpkgs.nixlore.dev>
In-Reply-To: <534977.rc3483540464@nixpkgs.nixlore.dev>
References: <534977@nixpkgs.nixlore.dev> <534977.rc3483540464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534977#discussion_r3485488990
X-GitHub-Login: findus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/oven-media-engine/ffmpeg-ome-minimal.nix b/pkgs/by-name/ov/oven-media-engine/ffmpeg-ome-minimal.nix
> @@ -0,0 +1,95 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    description = "Minimal FFmpeg build for OvenMediaEngine, replicating its upstream InstallPrerequisites.cmake configuration";
> +    homepage = "https://ffmpeg.org";
> +    license = lib.licenses.gpl3Plus;
> +    platforms = lib.platforms.linux;
> +  };

yes sorry, for some reason I thought it would be in scope of the package.nix maintainer list.
