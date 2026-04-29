From: "KitsuneDev" <KitsuneDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steamvr-linux-fixes: init at 0.1.3
Date: Wed, 29 Apr 2026 02:31:52 +0000
Message-ID: <503456.rc3158285495@nixpkgs.nixlore.dev>
In-Reply-To: <503456.rc3142500010@nixpkgs.nixlore.dev>
References: <503456@nixpkgs.nixlore.dev> <503456.rc3142500010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503456#discussion_r3158285495
X-GitHub-Login: KitsuneDev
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

It wouldn't build without it during my testing, sadly. I'm still experimenting with it, but I plan on maintaining and updating it if I find a way where this isn't needed.
