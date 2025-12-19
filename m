From: "danberdev" <danberdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hp-unified-linux-driver: init at 1.00.39.12_00.15
Date: Fri, 19 Dec 2025 02:34:07 +0000
Message-ID: <468537.rc2633360697@nixpkgs.nixlore.dev>
In-Reply-To: <468537.rc2632735477@nixpkgs.nixlore.dev>
References: <468537@nixpkgs.nixlore.dev> <468537.rc2632735477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468537#discussion_r2633360697
X-GitHub-Login: danberdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hp-unified-linux-driver/package.nix b/pkgs/by-name/hp/hp-unified-linux-driver/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +let
> +  version = "1.00.39.12_00.15";
> +  hpUldPlatforms = {
> +    x86_64-linux = "x86_64";
> +    i686-linux = "i386";
> +  };
> +  throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
> +  installationPath = hpUldPlatforms.${stdenv.hostPlatform.system} or throwSystem;

Thank you for your review! 

Added all the suggestions.
