From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixel-code: use installFonts, build from source
Date: Thu, 04 Jun 2026 01:33:19 +0000
Message-ID: <527795.rc3352902442@nixpkgs.nixlore.dev>
In-Reply-To: <527795.patch.9e30929df5f3@nixpkgs.nixlore.dev>
References: <527795@nixpkgs.nixlore.dev> <527795.patch.9e30929df5f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527795#discussion_r3352902442
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixel-code/package.nix b/pkgs/by-name/pi/pixel-code/package.nix
> @@ -1,25 +1,54 @@
> [...]
> +      ps: with ps; [
> +        fontmake
> +        fonttools
> +        ufolib2
> +        pillow
> +      ]
> +    ))
> +    woff2

These are all native build inputs, aren't they? I wouldn't expect any of them to need to be referenced by the result.
