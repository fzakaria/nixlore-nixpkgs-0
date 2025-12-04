From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noriskclient-launcher: init at 0.6.14
Date: Thu, 04 Dec 2025 00:40:43 +0000
Message-ID: <464650.rc2587029789@nixpkgs.nixlore.dev>
In-Reply-To: <464650.patch.8784eec75174@nixpkgs.nixlore.dev>
References: <464650@nixpkgs.nixlore.dev> <464650.patch.8784eec75174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464650#discussion_r2587029789
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noriskclient-launcher/package.nix b/pkgs/by-name/no/noriskclient-launcher/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    glib-networking
> +    gsettings-desktop-schemas
> +  ];
> +
> +  runtimeDependencies = lib.optionalString stdenv.hostPlatform.isLinux (

I don't understand this wrapper. It seems to be that the package is not working at all without which is not how we use wrappers.
