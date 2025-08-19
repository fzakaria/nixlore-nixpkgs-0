From: "skaphi" <skaphi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtklib-ex: init at 2.5.0
Date: Tue, 19 Aug 2025 09:42:23 +0000
Message-ID: <434823.rc2284714809@nixpkgs.nixlore.dev>
In-Reply-To: <434823@nixpkgs.nixlore.dev>
References: <434823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434823#discussion_r2284714809
X-GitHub-Login: skaphi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtklib-explorer/package.nix b/pkgs/by-name/rt/rtklib-explorer/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  doCheck = true;
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "CMAKE_INSTALL_DATAROOTDIR" "${placeholder "out"}/share")
> +  ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { };

I saw that other packages did something similar to this. Is my understanding correct that if I add this line, ryantm bot will automatically create pull requests to update this package and I only have to review and approve them? Or do I need to do something more in order for that to work?
