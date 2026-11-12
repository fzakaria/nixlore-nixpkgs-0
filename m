From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] shady: init at 0.3.0
Date: Thu, 12 Nov 2026 05:02:49 +0000
Message-ID: <586700.rc4546521163@nixpkgs.nixlore.dev>
In-Reply-To: <586700.patch.fe934a08888a@nixpkgs.nixlore.dev>
References: <586700@nixpkgs.nixlore.dev> <586700.patch.fe934a08888a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586700#discussion_r4546521163
X-GitHub-Login: evanwporter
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

Nix pkgs usually manages build type so I’d remove this
