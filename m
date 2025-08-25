From: "ktechmidas" <ktechmidas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Mon, 25 Aug 2025 08:57:02 +0000
Message-ID: <436160.rc2297516212@nixpkgs.nixlore.dev>
In-Reply-To: <436160.rc2297374738@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.rc2297374738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2297516212
X-GitHub-Login: ktechmidas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    copyDesktopItems
> +  ];
> +
> +  buildInputs = [
> +    gtk4
> +    glib
> +  ];
> +

Seems I did! When I went back to test, I was using an old nix-store - fixed now!
