From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Fri, 03 Apr 2026 09:32:06 +0000
Message-ID: <506150.rc3032177056@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3032161387@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3032161387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3032177056
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  version = "2026.03";
> +in
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "mpm";
> +  inherit version;
> +
> +  src = fetchurl {
> +    url = "https://ssd.mathworks.com/supportfiles/downloads/mpm/${version}/maca64/mpm";

Thanks @MiniHarinn
