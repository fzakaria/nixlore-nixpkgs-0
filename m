From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Wed, 08 Apr 2026 09:30:41 +0000
Message-ID: <506150.rc3050428533@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3049414107@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3049414107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3050428533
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

I've just done a clean build on my NixOS. All worked.

I did have the same error as you at some point, not sure why.
