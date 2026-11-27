From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhythia: init at 0.2.0
Date: Fri, 27 Nov 2026 05:28:29 +0000
Message-ID: <562711.rc4715989285@nixpkgs.nixlore.dev>
In-Reply-To: <562711.patch.e45a37f19309@nixpkgs.nixlore.dev>
References: <562711@nixpkgs.nixlore.dev> <562711.patch.e45a37f19309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562711#discussion_r4715989285
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rh/rhythia/package.nix b/pkgs/by-name/rh/rhythia/package.nix
> @@ -0,0 +1,190 @@
> [...]
> +    libxkbcommon
> +    libxrandr
> +    libxrender
> +    udev
> +    wayland
> +  ];
> +
> +  desktopItems = [

Just a nit from me, Its generally a bit neater to have the desktop items below all the phases.
