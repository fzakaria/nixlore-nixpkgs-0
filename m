From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] millisecond: init at 0.2.0
Date: Mon, 17 Nov 2025 21:57:15 +0000
Message-ID: <458519.rc2535633689@nixpkgs.nixlore.dev>
In-Reply-To: <458519.rc2535368634@nixpkgs.nixlore.dev>
References: <458519@nixpkgs.nixlore.dev> <458519.rc2535368634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458519#discussion_r2535633689
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millisecond/package.nix b/pkgs/by-name/mi/millisecond/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    desktop-file-utils
> +    glib
> +    gobject-introspection
> +    gtk4
> +    meson
> +    ninja
> +    pkg-config
> +    pythonEnv

https://github.com/NixOS/nixpkgs/blob/8a402b4316b349ed1d1bbf5bcc0f340edb446ea1/pkgs/by-name/pa/passes/package.nix#L36-L47

Yeah, other libadwaita python applications have a similar pattern
