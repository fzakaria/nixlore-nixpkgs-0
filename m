From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cardwire: init and nixos/cardwired: init
Date: Sun, 28 Jun 2026 16:16:32 +0000
Message-ID: <520557.rc3488168145@nixpkgs.nixlore.dev>
In-Reply-To: <520557.patch.b10318756379@nixpkgs.nixlore.dev>
References: <520557@nixpkgs.nixlore.dev> <520557.patch.b10318756379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520557#discussion_r3488168145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cardwire/package.nix b/pkgs/by-name/ca/cardwire/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    hash = "sha256-dN9F6nd7ypOnxHWC7rSu3oskDhBSN6QqLxRrWYW/9wI=";
> +  };
> +  cargoHash = "sha256-WStOjlZSh8/MHyTEo8Yd4SfMG7flQ7Uo/hBDt2clnpQ=";
> +  meta = {
> +    description = "GPU manager for laptop and workstation";
> +    platforms = [ "x86_64-linux" ];
> +    homepage = "https://opengamingcollective.github.io/cardwire/";
> +    license = lib.licenses.gpl3;

gpl3Plus or gpl3Only?
