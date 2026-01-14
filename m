From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdp8: init at 8.0.1
Date: Wed, 14 Jan 2026 16:08:16 +0000
Message-ID: <478994.rc2691090911@nixpkgs.nixlore.dev>
In-Reply-To: <478994.rc2689239261@nixpkgs.nixlore.dev>
References: <478994@nixpkgs.nixlore.dev> <478994.rc2689239261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478994#discussion_r2691090911
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdp8/package.nix b/pkgs/by-name/cd/cdp8/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")

removed it, turns out it wasn't necessary after all
