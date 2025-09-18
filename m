From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowemu: init at 1.1.0
Date: Thu, 18 Sep 2025 00:10:18 +0000
Message-ID: <440511.rc2357068128@nixpkgs.nixlore.dev>
In-Reply-To: <440511.patch.213f7a3b1606@nixpkgs.nixlore.dev>
References: <440511@nixpkgs.nixlore.dev> <440511.patch.213f7a3b1606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440511#discussion_r2357068128
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowemu/package.nix b/pkgs/by-name/sn/snowemu/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +      desktopName = "Snow Emulator";
> +      comment = meta.description;
> +      genericName = "Vintage Macintosh emulator";
> +      categories = [
> +        "Game"
> +        "Emulator"
> +      ];
> +    })

Please hardcode the name and description.
