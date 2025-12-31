From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starfox64recomp: init at 1.0.3
Date: Wed, 31 Dec 2025 20:41:12 +0000
Message-ID: <474000.rc2655871475@nixpkgs.nixlore.dev>
In-Reply-To: <474000.patch.08380305f1e4@nixpkgs.nixlore.dev>
References: <474000@nixpkgs.nixlore.dev> <474000.patch.08380305f1e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474000#discussion_r2655871475
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starfox64recomp/package.nix b/pkgs/by-name/st/starfox64recomp/package.nix
> @@ -0,0 +1,179 @@
> [...]
> +    substituteInPlace lib/rt64/CMakeLists.txt \
> +      --replace-fail "\''${PROJECT_SOURCE_DIR}/src/contrib/dxc/lib/x64" "${directx-shader-compiler}/lib/" \
> +      --replace-fail "\''${PROJECT_SOURCE_DIR}/src/contrib/dxc/bin/x64/dxc-linux" "${directx-shader-compiler}/bin/dxc" \
> +      --replace-fail "\''${PROJECT_SOURCE_DIR}/src/contrib/dxc/inc" "${directx-shader-compiler.src}/include/dxc"
> +
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "\''${PROJECT_SOURCE_DIR}/lib/rt64/src/contrib/dxc/lib/x64" "${directx-shader-compiler}/lib/" \
> +      --replace-fail "\''${PROJECT_SOURCE_DIR}/lib/rt64/src/contrib/dxc/bin/x64/dxc-linux" "${directx-shader-compiler}/bin/dxc"

What about aarch64?
