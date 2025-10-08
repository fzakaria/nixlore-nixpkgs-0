From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspi-utils: init at 0-unstable-2025-10-02
Date: Wed, 08 Oct 2025 14:15:44 +0000
Message-ID: <449925.rc2414021671@nixpkgs.nixlore.dev>
In-Reply-To: <449925.patch.a87ef10fc4d3@nixpkgs.nixlore.dev>
References: <449925@nixpkgs.nixlore.dev> <449925.patch.a87ef10fc4d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449925#discussion_r2414021671
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raspi-utils/package.nix b/pkgs/by-name/ra/raspi-utils/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    platforms = [
> +      "armv6l-linux"
> +      "armv7l-linux"
> +      "aarch64-linux"
> +      "x86_64-linux"
> +    ];
> +    maintainers = with lib.maintainers; [
> +      gigglesquid

You can add me as maintainer if you want, however, I'm in the process of phasing out my Raspberry Pi for serious use, so I might drop maintainership later if it ends up in a drawer.
