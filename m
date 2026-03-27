From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.13.0 -> 0.15.0, shadps4-qtlauncher: init at 224
Date: Fri, 27 Mar 2026 16:55:08 +0000
Message-ID: <474696.rc3002118410@nixpkgs.nixlore.dev>
In-Reply-To: <474696.patch.9e945edf7f10@nixpkgs.nixlore.dev>
References: <474696@nixpkgs.nixlore.dev> <474696.patch.9e945edf7f10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474696#discussion_r3002118410
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
> @@ -1,185 +1,121 @@
> [...]
> +
> +      description = emulator.meta.description + " (Qt UI)";
> +      homepage = "https://github.com/shadps4-emu/shadps4-qtlauncher";
> +      mainProgram = "shadps4-qt";
> +    };
> +  });
> +in
> +if withGUI then qtGUI else emulator

Considering how little code they share, can we just move `shadps4-qt` to its own `pkgs/by-name` dir?
