From: "Leha44581" <Leha44581@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubyz: init at 0.4.2
Date: Sat, 21 Feb 2026 21:56:13 +0000
Message-ID: <455683.rc2836709316@nixpkgs.nixlore.dev>
In-Reply-To: <455683.rc2835161116@nixpkgs.nixlore.dev>
References: <455683@nixpkgs.nixlore.dev> <455683.rc2835161116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455683#discussion_r2836709316
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubyz/package.nix b/pkgs/by-name/cu/cubyz/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +    owner = "PixelGuys";
> +    repo = "Cubyz-Assets";
> +    rev = "e4bc38baffdeb9912280eefeebb7d40e8e95fa3f";
> +    hash = "sha256-uPHH5hWcw/HJ/AiXK+FsvQLycvTBJ1LIsnGOzF/KXlk=";
> +  };
> +
> +  postPatch = ''
> +    ln -s ${callPackage ./deps.nix { }} $ZIG_GLOBAL_CACHE_DIR/p

Got it, my repo was out of date
