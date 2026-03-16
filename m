From: "solonovamax" <solonovamax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] depthai-core: init at 3.5.0
Date: Mon, 16 Mar 2026 15:44:47 +0000
Message-ID: <500215.rc2941238712@nixpkgs.nixlore.dev>
In-Reply-To: <500215.rc2938222381@nixpkgs.nixlore.dev>
References: <500215@nixpkgs.nixlore.dev> <500215.rc2938222381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500215#discussion_r2941238712
X-GitHub-Login: solonovamax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-core/package.nix b/pkgs/by-name/de/depthai-core/package.nix
> @@ -0,0 +1,171 @@
> [...]
> +    zlib
> +  ]
> +  ++ lib.optional opencvSupport (
> +    opencv4.override {
> +      enableGtk2 = true;
> +      enableGtk3 = true;
> +    }
> +  );

I checked, and they're not from examples or tests. odd it compiles without them, as they look mandatory
