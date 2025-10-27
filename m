From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] aliases: clean up
Date: Mon, 27 Oct 2025 18:35:08 +0000
Message-ID: <456065.rc2466676276@nixpkgs.nixlore.dev>
In-Reply-To: <456065.rc2465419141@nixpkgs.nixlore.dev>
References: <456065@nixpkgs.nixlore.dev> <456065.rc2465419141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456065#discussion_r2466676276
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -237,10 +237,10 @@ mapAliases {
> [...]
> -  system = lib.warnOnInstantiate "'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'" stdenv.hostPlatform.system; # Converted to warning 2025-10-27
> -  buildPlatform = lib.warnOnInstantiate "'buildPlatform' has been renamed to/replaced by 'stdenv.buildPlatform'" stdenv.buildPlatform; # Converted to warning 2025-10-27
> -  hostPlatform = lib.warnOnInstantiate "'hostPlatform' has been renamed to/replaced by 'stdenv.hostPlatform'" stdenv.hostPlatform; # Converted to warning 2025-10-27
> -  targetPlatform = lib.warnOnInstantiate "'targetPlatform' has been renamed to/replaced by 'stdenv.targetPlatform'" stdenv.targetPlatform; # Converted to warning 2025-10-27
> +  system = stdenv.hostPlatform.system; # Added 2021-10-22
> +  buildPlatform = stdenv.buildPlatform; # Added 2023-01-09
> +  hostPlatform = stdenv.hostPlatform; # Added 2023-01-09
> +  targetPlatform = stdenv.targetPlatform; # Added 2023-01-09

I hope I did not misremember what the goal was, then 😅
