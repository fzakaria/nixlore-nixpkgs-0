From: "Allsimon" <Allsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-tm-t88vi: init at 3.0.0.0
Date: Sun, 07 Dec 2025 12:31:42 +0000
Message-ID: <446904.rc2596277257@nixpkgs.nixlore.dev>
In-Reply-To: <446904.rc2594985136@nixpkgs.nixlore.dev>
References: <446904@nixpkgs.nixlore.dev> <446904.rc2594985136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446904#discussion_r2596277257
X-GitHub-Login: Allsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-tm-t88vi/package.nix b/pkgs/by-name/ep/epson-tm-t88vi/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  buildInputs = [ cups ];
> +  nativeBuildInputs = [ cmake ];
> +
> +  unpackPhase = ''
> +    runHook preUnpack
> +
> +    tar -zxf $src/tmx-cups-src-ThermalReceipt-${finalAttrs.version}.tar.gz --strip-components=1 -C .

I'm not entirely sure what you're referring to. The ZIP file contains three tar.gz files, and we only need one of 
them.
