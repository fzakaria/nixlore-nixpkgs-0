From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixel-code: use installFonts, build from source
Date: Thu, 04 Jun 2026 02:14:02 +0000
Message-ID: <527795.rc3353020770@nixpkgs.nixlore.dev>
In-Reply-To: <527795.rc3352902442@nixpkgs.nixlore.dev>
References: <527795@nixpkgs.nixlore.dev> <527795.rc3352902442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527795#discussion_r3353020770
X-GitHub-Login: pancaek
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

oh wait, yes they are, thanks for catching!
