From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] palera1n: init at 2.2.1-unstable-2026-01-17
Date: Fri, 04 Sep 2026 15:05:40 +0000
Message-ID: <499940.rc3935291232@nixpkgs.nixlore.dev>
In-Reply-To: <499940.patch.6e6d96e05170@nixpkgs.nixlore.dev>
References: <499940@nixpkgs.nixlore.dev> <499940.patch.6e6d96e05170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499940#discussion_r3935291232
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/palera1n/package.nix b/pkgs/by-name/pa/palera1n/package.nix
> @@ -0,0 +1,135 @@
> [...]
> +    aarch64-linux = "linux-arm64";
> +    i686-linux = "linux-x86";
> +    armv7l-linux = "linux-armel";
> +  };
> +  checkra1nName = checkra1nNames.${stdenv.hostPlatform.system};
> +  checkra1n = fetchurl {
> +    url = "https://assets.checkra.in/downloads/preview/${checkra1nVersion}/checkra1n-${checkra1nName}";
> +    sha256 = "sha256-UxVNh1lM9nxWZZ8kVH8bW7Uzb4TqWMLULyWnst+BqWQ=";

When you download different binaries per platform, you also need to set the hash per platform
