From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.libplasma: Install generated headers
Date: Wed, 11 Mar 2026 13:01:04 +0000
Message-ID: <498862.rc2918223459@nixpkgs.nixlore.dev>
In-Reply-To: <498862.rc2918192895@nixpkgs.nixlore.dev>
References: <498862@nixpkgs.nixlore.dev> <498862.rc2918192895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498862#discussion_r2918223459
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/plasma/libplasma/install-wayland-headers.patch b/pkgs/kde/plasma/libplasma/install-wayland-headers.patch
> @@ -0,0 +1,12 @@
> +src/plasmaquick/CMakeLists.txt --- CMake
> +156    )
> +157    
> +158    set(plasmaquick_LIB_INCLUDES
> +159        ${CMAKE_CURRENT_BINARY_DIR}/plasmaquick_export.h
> +   160     ${CMAKE_CURRENT_BINARY_DIR}/qwayland-plasma-shell.h

No :see_no_evil: I already fixed it.
