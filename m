From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guitarix: move to by-name and refactor
Date: Tue, 16 Dec 2025 03:12:06 +0000
Message-ID: <470920.rc2621595389@nixpkgs.nixlore.dev>
In-Reply-To: <470920.rc2617931053@nixpkgs.nixlore.dev>
References: <470920@nixpkgs.nixlore.dev> <470920.rc2617931053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470920#discussion_r2621595389
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guitarix/package.nix b/pkgs/by-name/gu/guitarix/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +  sassc,
> +  wafHook,
> +  which,
> +  wrapGAppsHook3,
> +  zita-convolver,
> +  zita-resampler,
> +
> +  enableFaust ? !stdenv.hostPlatform.isLinux, # Transpiles Faust DSP code to C++

Yes. Theoretically, guitarix works on darwin and BSD. But, I haven't been able to get it building so the platform is set to linux. If someone were to get it working, this would become relevant. Basically, this is anticipating an expansion of the target platforms.
