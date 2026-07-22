From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Wed, 22 Jul 2026 18:55:48 +0000
Message-ID: <443747.rc3632979416@nixpkgs.nixlore.dev>
In-Reply-To: <443747.rc3186377169@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.rc3186377169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r3632979416
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophernicus/package.nix b/pkgs/by-name/go/gophernicus/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  '';
> +
> +  configureFlags = [
> +    "--prefix=/"
> +    "--gopherroot=/share/gophernicus/gopher"
> +  ]
> +  ++ (lib.optionals systemdSupport) [
> +    "--listener=systemd"

Added support
