From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Thu, 05 Nov 2026 21:05:04 +0000
Message-ID: <583190.rc4486051964@nixpkgs.nixlore.dev>
In-Reply-To: <583190.patch.f7fc918b7602@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.patch.f7fc918b7602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4486051964
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum-integration/package.nix b/pkgs/by-name/ma/magnum-integration/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  patches = lib.optional withImguiIntegration ./imgui_disable_tests.patch;
> +
> +  meta = with lib; {
> +    description = "Integration libraries for the Magnum C++11 graphics engine";
> +    homepage = "https://github.com/mosra/magnum-integration";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ arntanguy ];
> +    platforms = platforms.all;

Wrong
