From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lookout: init at 0.3.11
Date: Wed, 19 Aug 2026 14:34:48 +0000
Message-ID: <553214.rc3813938046@nixpkgs.nixlore.dev>
In-Reply-To: <553214.patch.6e15322374cb@nixpkgs.nixlore.dev>
References: <553214@nixpkgs.nixlore.dev> <553214.patch.6e15322374cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553214#discussion_r3813938046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lookout/package.nix b/pkgs/by-name/lo/lookout/package.nix
> @@ -0,0 +1,142 @@
> [...]
> +    libgbm
> +    librsvg
> +    openssl
> +    pipewire
> +    webkitgtk_4_1
> +  ];
> +
> +  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''

I think some of these should be patch files
