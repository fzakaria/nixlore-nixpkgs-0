From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] legendsbrowser2: init at 2.0.10
Date: Tue, 14 Oct 2025 12:09:23 +0000
Message-ID: <450632.rc2428923428@nixpkgs.nixlore.dev>
In-Reply-To: <450632.r3335261119@nixpkgs.nixlore.dev>
References: <450632@nixpkgs.nixlore.dev> <450632.r3335261119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450632#discussion_r2428923428
X-GitHub-Login: Sigmanificient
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

I dont know the `buildGoModule` all that well, but this does not work with the default `buildPhase`?
