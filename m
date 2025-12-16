From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guitarix: move to by-name and refactor
Date: Tue, 16 Dec 2025 03:33:04 +0000
Message-ID: <470920.rc2621627220@nixpkgs.nixlore.dev>
In-Reply-To: <470920.rc2617931053@nixpkgs.nixlore.dev>
References: <470920@nixpkgs.nixlore.dev> <470920.rc2617931053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470920#discussion_r2621627220
X-GitHub-Login: Prince213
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

I'd suggest adding a comment right above the line of `meta.platforms` so future reviewers kind of know that the package could potentially work on macOS and BSDs.
