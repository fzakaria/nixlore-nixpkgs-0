From: "hrrs01" <hrrs01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urdf-viz: init at 0.46.1
Date: Sun, 14 Dec 2025 17:38:42 +0000
Message-ID: <470290.rc2617353946@nixpkgs.nixlore.dev>
In-Reply-To: <470290.rc2617348929@nixpkgs.nixlore.dev>
References: <470290@nixpkgs.nixlore.dev> <470290.rc2617348929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470290#discussion_r2617353946
X-GitHub-Login: hrrs01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/urdf-viz/package.nix b/pkgs/by-name/ur/urdf-viz/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    xorg.libXcursor
> +    xorg.libXrandr
> +    xorg.libXinerama
> +    xorg.libXi
> +  ];
> +
> +  meta = {
> +    description = "visualize URDF/XACRO file, URDF Viewer works on Windows/MacOS/Linux";

Applied through a squash 😄
