From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Tue, 12 Aug 2025 21:55:29 +0000
Message-ID: <433154.rc2271383653@nixpkgs.nixlore.dev>
In-Reply-To: <433154.patch.d0c03e4c5abf@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev> <433154.patch.d0c03e4c5abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#discussion_r2271383653
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/README.md b/pkgs/by-name/ni/nixos-init/README.md
> @@ -0,0 +1,66 @@
> [...]
> +
> +- We already have a native API that can be used to easily extend the system
> +  (`systemd.services`). This is in all ways superior to the stringified and
> +  sequential nature of the `activationScripts`.
> +- Most things can be started much later than you would typically assume.
> +  Because systemd services are parallelized, this should improve startup time.
> +- Using a fully fledged programming language makes writing correct software
> +  easier and should improve the quality of the NixOS boot code.

I'd move this one bullet point up, and maybe add a "For the remaining functionality needed, …" in front.
