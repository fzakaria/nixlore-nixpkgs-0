From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripplerx: init at 1.5.18
Date: Sat, 04 Oct 2025 13:39:30 +0000
Message-ID: <442930.rc2403979452@nixpkgs.nixlore.dev>
In-Reply-To: <442930.rc2403858923@nixpkgs.nixlore.dev>
References: <442930@nixpkgs.nixlore.dev> <442930.rc2403858923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442930#discussion_r2403979452
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ripplerx/package.nix b/pkgs/by-name/ri/ripplerx/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    libXcursor
> +    libXext
> +    libXinerama
> +    libXrandr
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "BUILD_STANDALONE" "OFF") # doesn't start

That's great, thanks! Added the fix, icon and desktop file, all of which I've tested to be working on my machine.
