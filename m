From: "janTatesa" <janTatesa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lucide: init at 0.541.0
Date: Mon, 25 Aug 2025 14:38:46 +0000
Message-ID: <436766.rc2298301301@nixpkgs.nixlore.dev>
In-Reply-To: <436766.rc2298168955@nixpkgs.nixlore.dev>
References: <436766@nixpkgs.nixlore.dev> <436766.rc2298168955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436766#discussion_r2298301301
X-GitHub-Login: janTatesa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/lucide/default.nix b/pkgs/data/fonts/lucide/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/fonts/truetype
> +    cp -a *.ttf $out/share/fonts/truetype/
> +  '';
> +
> +  sourceRoot = ".";

Without this it doesn't build
