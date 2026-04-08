From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Wed, 08 Apr 2026 07:00:44 +0000
Message-ID: <506150.rc3049680108@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3049414107@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3049414107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3049680108
X-GitHub-Login: yzhou216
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

I tested this on `x86_64-linux` and I'm getting platform is not supported.
