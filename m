From: "galister" <galister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wayvr: init at 26.1.2
Date: Sat, 10 Jan 2026 13:07:58 +0000
Message-ID: <478553.rc2678641341@nixpkgs.nixlore.dev>
In-Reply-To: <478553.patch.0465aeb80666@nixpkgs.nixlore.dev>
References: <478553@nixpkgs.nixlore.dev> <478553.patch.0465aeb80666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478553#discussion_r2678641341
X-GitHub-Login: galister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayvr/package.nix b/pkgs/by-name/wa/wayvr/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  passthru = {
> +    tests.testVersion = testers.testVersion { package = wayvr; };
> +
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Wayland/X11 desktop overlay for SteamVR and OpenXR compositors";

The AUR description was changed slightly:
https://aur.archlinux.org/packages/wayvr
