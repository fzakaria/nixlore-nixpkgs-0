From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgui: 1.91.4 -> 1.92.3
Date: Wed, 08 Apr 2026 17:37:52 +0000
Message-ID: <444588.rc3053114965@nixpkgs.nixlore.dev>
In-Reply-To: <444588.rc2369501245@nixpkgs.nixlore.dev>
References: <444588@nixpkgs.nixlore.dev> <444588.rc2369501245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444588#discussion_r3053114965
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imgui/package.nix b/pkgs/by-name/im/imgui/package.nix
> @@ -84,15 +86,21 @@ stdenv.mkDerivation rec {
> [...]
> -  nativeBuildInputs = [ cmake ];
> +  nativeBuildInputs = [
> +    cmake
> +    xorg.libX11
> +    xorg.libXcursor
> +    xorg.libXrandr
> +    wayland
> +  ];

Please move them to buildInputs
