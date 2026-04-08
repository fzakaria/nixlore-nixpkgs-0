From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Wed, 08 Apr 2026 06:43:28 +0000
Message-ID: <506150.rc3049609903@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3049414107@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3049414107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3049609903
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    '';
> +
> +    meta = {
> +      description = "MATLAB Package Manager";
> +      homepage = "https://www.mathworks.com/products/mpm.html";
> +      license = lib.licenses.unfree;
> +      maintainers = with lib.maintainers; [ djmaxus ];
> +      platforms = lib.attrNames supported_platforms;

I presume it gives me exactly the list of platforms used as attributes in supported_platforms binding

https://noogle.dev/f/lib/attrNames

I, of course, tested this with nix-build
