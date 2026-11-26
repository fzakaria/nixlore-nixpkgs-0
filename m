From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garage-webadmin: init at v0.2.3
Date: Thu, 26 Nov 2026 14:17:58 +0000
Message-ID: <593395.rc4709615018@nixpkgs.nixlore.dev>
In-Reply-To: <593395.rc4704432105@nixpkgs.nixlore.dev>
References: <593395@nixpkgs.nixlore.dev> <593395.rc4704432105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593395#discussion_r4709615018
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/garage-webadmin/package.nix b/pkgs/by-name/ga/garage-webadmin/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +      nickcao
> +      _0x4A6F
> +      teutat3s
> +      herbetom
> +      anish
> +    ];
> +  };
> +  platforms = lib.platforms.linux ++ lib.platforms.darwin;

I went with the linux and darwin combo because that is what the garage package is using. Not really much point in having that different because the package seems (like we have it currently) quite useless outside of being an garage dependency
