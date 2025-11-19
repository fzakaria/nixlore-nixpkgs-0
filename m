From: "backtail" <backtail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] millisecond: init at 0.2.0
Date: Wed, 19 Nov 2025 08:28:57 +0000
Message-ID: <458519.rc2541020662@nixpkgs.nixlore.dev>
In-Reply-To: <458519.rc2535368634@nixpkgs.nixlore.dev>
References: <458519@nixpkgs.nixlore.dev> <458519.rc2535368634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458519#discussion_r2541020662
X-GitHub-Login: backtail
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

It does need a Python runtime as per build requirements from the [README.md](https://github.com/gaheldev/Millisecond/blob/818d1947e2227b501d9cd7ecf51e89aeea5394f6/README.md?plain=1#L54)

It was not required when running on my system, even with the `--pure` flag. Also, I have no Python installed systemwide and the program runs totally fine.

However, thanks for putting it `buildInputs` in the other PR!
