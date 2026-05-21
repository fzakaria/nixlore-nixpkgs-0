From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] partydeck: init at 0.8.6
Date: Thu, 21 May 2026 01:20:13 +0000
Message-ID: <522351.rc3278069292@nixpkgs.nixlore.dev>
In-Reply-To: <522351.patch.f0bf4bbba319@nixpkgs.nixlore.dev>
References: <522351@nixpkgs.nixlore.dev> <522351.patch.f0bf4bbba319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522351#discussion_r3278069292
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gamescope-kbm/package.nix b/pkgs/by-name/ga/gamescope-kbm/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    postInstall = ''
> +      mv $out/bin/gamescope $out/bin/gamescope-kbm
> +    ''
> +    +
> +      builtins.replaceStrings [ "$out/bin/gamescope" ] [ "$out/bin/gamescope-kbm" ]
> +        previousAttrs.postInstall;
> +
> +    passthru = { };

What is this for?
