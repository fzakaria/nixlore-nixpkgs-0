From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rvgl-launcher: init at 0.1.23.1030a4-rev1
Date: Mon, 25 May 2026 21:18:06 +0000
Message-ID: <501666.rc3299981193@nixpkgs.nixlore.dev>
In-Reply-To: <501666.patch.bfb0a06f75ea@nixpkgs.nixlore.dev>
References: <501666@nixpkgs.nixlore.dev> <501666.patch.bfb0a06f75ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501666#discussion_r3299981193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rv/rvgl-launcher/package.nix b/pkgs/by-name/rv/rvgl-launcher/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +        libvorbis
> +        fluidsynth
> +        gtk3 # This gtk3 package is not strictly needed but it will write constant errors to the log without it.
> +      ];
> +  };
> +
> +in
> +# Wrap the whole thing in a no-compile derivation for the strictDeps and __structuredAttrs to apply.

Or we overrideAttrs on buildFHS
