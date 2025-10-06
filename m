From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctagdrc: init at 0.1.1
Date: Mon, 06 Oct 2025 10:46:43 +0000
Message-ID: <443017.rc2405676728@nixpkgs.nixlore.dev>
In-Reply-To: <443017.patch.d20cfa8f5f4b@nixpkgs.nixlore.dev>
References: <443017@nixpkgs.nixlore.dev> <443017.patch.d20cfa8f5f4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443017#discussion_r2405676728
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ct/ctagdrc/package.nix b/pkgs/by-name/ct/ctagdrc/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +
> +  buildInputs = [

The final output only depends on: alsa-lib, fontconfig, libXtst, libxrandr, libxcursor, libXinerama, libxext, libxrender, libXcomposite, libx11, freetype, libxdmcp

Are all these other libraries really required to build the package?
