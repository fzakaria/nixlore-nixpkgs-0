From: "ktechmidas" <ktechmidas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Sun, 24 Aug 2025 07:35:35 +0000
Message-ID: <436160.rc2296549096@nixpkgs.nixlore.dev>
In-Reply-To: <436160.rc2296370938@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.rc2296370938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2296549096
X-GitHub-Login: ktechmidas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +    categories = [
> +      "Network"
> +      "GTK"
> +    ];
> +    startupNotify = true;
> +  };
> +
> +  nmgui = stdenv.mkDerivation rec {

Do you have an example of this anywhere? I'm happy to take a look, but the documentation on finalAttrs looks very heavy
