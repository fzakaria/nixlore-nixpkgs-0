From: "coolGi69" <coolGi69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steamvr-linux-fixes: init at 0.1.3
Date: Sat, 25 Apr 2026 20:06:12 +0000
Message-ID: <503456.rc3142500010@nixpkgs.nixlore.dev>
In-Reply-To: <503456.patch.09daa4363918@nixpkgs.nixlore.dev>
References: <503456@nixpkgs.nixlore.dev> <503456.patch.09daa4363918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503456#discussion_r3142500010
X-GitHub-Login: coolGi69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamvr-linux-fixes/package.nix b/pkgs/by-name/st/steamvr-linux-fixes/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [
> +    vulkan-headers
> +    vulkan-loader
> +  ];
> +
> +  env.NIX_CFLAGS_LINK = "-Wl,-z,noexecstack";

Is this necessary? It seems to work fine without it, and [the project document doesn't mention needing it](https://github.com/BnuuySolutions/SteamVRLinuxFixes#building-from-source-and-installing).
