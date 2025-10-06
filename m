From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ntrviewer-hr: init at 0.3.5.6
Date: Mon, 06 Oct 2025 19:13:51 +0000
Message-ID: <440787.rc2408067623@nixpkgs.nixlore.dev>
In-Reply-To: <440787.patch.79776597f666@nixpkgs.nixlore.dev>
References: <440787@nixpkgs.nixlore.dev> <440787.patch.79776597f666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440787#discussion_r2408067623
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntrviewer-hr/package.nix b/pkgs/by-name/nt/ntrviewer-hr/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  lcms,
> +  libunwind,
> +  shaderc,
> +  nasm,
> +  libretro-shaders-slang,
> +}:
> +let
> +  slang_shader_location = "${libretro-shaders-slang}/share/libretro/shaders/shaders_slang";

I'd probably move this into `installPhase = let ... in ''` for readability, but that's just a preference
