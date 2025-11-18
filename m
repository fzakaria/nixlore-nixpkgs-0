From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] millisecond: init at 0.2.0
Date: Tue, 18 Nov 2025 17:03:23 +0000
Message-ID: <458519.rc2539007231@nixpkgs.nixlore.dev>
In-Reply-To: <458519.rc2535368634@nixpkgs.nixlore.dev>
References: <458519@nixpkgs.nixlore.dev> <458519.rc2535368634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458519#discussion_r2539007231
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

Yeah, you're right. I thought the package was being compiled into a binary, but it's actually just a wrapper around the Python script. So it should be at buildInputs, I will open a PR for it
