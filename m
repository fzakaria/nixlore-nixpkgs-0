From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Fri, 03 Apr 2026 08:37:49 +0000
Message-ID: <506150.rc3032011900@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3032011900
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  src = fetchurl {
> +    url = "https://ssd.mathworks.com/supportfiles/downloads/mpm/${version}/maca64/mpm";
> +    sha256 = "sha256-ESqG7cmVvWfilKN/pM/f6bxPv5Vs8wJ5p2Ne8DD4dI8=";
> +  };
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +  dontUnpack = true;

I don't think these are needed here, if they already get skipped automatically.
