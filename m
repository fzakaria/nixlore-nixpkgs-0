From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noriskclient-launcher: init at 0.6.14
Date: Thu, 04 Dec 2025 15:07:39 +0000
Message-ID: <464650.rc2589454692@nixpkgs.nixlore.dev>
In-Reply-To: <464650.rc2587029789@nixpkgs.nixlore.dev>
References: <464650@nixpkgs.nixlore.dev> <464650.rc2587029789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464650#discussion_r2589454692
X-GitHub-Login: Hythera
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

Oh, thank you. I totally missed that 😅
