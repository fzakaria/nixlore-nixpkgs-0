From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucon64: init at 2.2.2
Date: Fri, 01 Aug 2025 12:14:42 +0000
Message-ID: <430088.rc2247829047@nixpkgs.nixlore.dev>
In-Reply-To: <430088.patch.628d69a66579@nixpkgs.nixlore.dev>
References: <430088@nixpkgs.nixlore.dev> <430088.patch.628d69a66579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430088#discussion_r2247829047
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uc/ucon64/package.nix b/pkgs/by-name/uc/ucon64/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ];
> +
> +  preConfigure = ''
> +    cd src
> +  '';
> +
> +  configureFlags = lib.optionals (!stdenv.hostPlatform.isx86) [
> +    "--disable-parallel"

Why? (error message?)
