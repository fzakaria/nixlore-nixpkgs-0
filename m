From: "hekazu" <hekazu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raphael-xiv: init at 0.28.6
Date: Fri, 27 Mar 2026 10:44:13 +0000
Message-ID: <498518.rc3000264585@nixpkgs.nixlore.dev>
In-Reply-To: <498518.rc2997883239@nixpkgs.nixlore.dev>
References: <498518@nixpkgs.nixlore.dev> <498518.rc2997883239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498518#discussion_r3000264585
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raphael-xiv/package.nix b/pkgs/by-name/ra/raphael-xiv/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    libx11
> +    libxcursor
> +    libxi
> +    vulkan-loader
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    wayland
> +  ];

For the time being, I kept `runtimeDependencies` and represented them with the `remove` model. Let me know if the other approach would've been better.
