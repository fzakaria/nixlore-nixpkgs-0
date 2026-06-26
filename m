From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oven-media-engine: 0.17.1-> 0.20.5
Date: Fri, 26 Jun 2026 19:04:39 +0000
Message-ID: <534977.rc3483540464@nixpkgs.nixlore.dev>
In-Reply-To: <534977.patch.63ab58e13ea9@nixpkgs.nixlore.dev>
References: <534977@nixpkgs.nixlore.dev> <534977.patch.63ab58e13ea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534977#discussion_r3483540464
X-GitHub-Login: TornaxO7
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

Did you forget to add yourself as the maintainer for this package?
