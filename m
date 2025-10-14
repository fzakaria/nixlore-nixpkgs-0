From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] legendsbrowser2: init at 2.0.10
Date: Tue, 14 Oct 2025 12:51:38 +0000
Message-ID: <450632.rc2429050735@nixpkgs.nixlore.dev>
In-Reply-To: <450632.rc2428923428@nixpkgs.nixlore.dev>
References: <450632@nixpkgs.nixlore.dev> <450632.rc2428923428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450632#discussion_r2429050735
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/legends-browser2/default.nix b/pkgs/games/dwarf-fortress/legends-browser2/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    hash = "sha256-wttBw3AKHkPCgoxnaxI8IZSPuw2xLoCK/9joAYFWPM8=";
> +  };
> +  vendorHash = "sha256-W7hc+U+rJZgXzcYoUHTG29j2xvJ/xTbBgDaiO7CVGnk=";
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    go build -o legendsbrowser2

It does build without specifying `buildPhase`, but the output binary defaults to `backend`. I can see if there's another way to have it output to legendsbrowser2 nicely.
