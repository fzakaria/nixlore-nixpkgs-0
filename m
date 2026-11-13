From: "jihoo12" <jihoo12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] shady: init at 0.3.0
Date: Fri, 13 Nov 2026 08:06:34 +0000
Message-ID: <586700.rc4561032455@nixpkgs.nixlore.dev>
In-Reply-To: <586700.rc4546521163@nixpkgs.nixlore.dev>
References: <586700@nixpkgs.nixlore.dev> <586700.rc4546521163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586700#discussion_r4561032455
X-GitHub-Login: jihoo12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shady/package.nix b/pkgs/by-name/sh/shady/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    libGL
> +    lua5_4
> +    cairo
> +    pango
> +    fontconfig
> +  ];
> +
> +  mesonBuildType = "release";

Thanks for the review! Removed mesonBuildType = "release" as suggested
