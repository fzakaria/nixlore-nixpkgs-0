From: "YongDo-Hyun" <YongDo-Hyun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meshmc: init at 7.0.1
Date: Mon, 13 Apr 2026 17:04:29 +0000
Message-ID: <509620.rc3074581209@nixpkgs.nixlore.dev>
In-Reply-To: <509620.rc3074514866@nixpkgs.nixlore.dev>
References: <509620@nixpkgs.nixlore.dev> <509620.rc3074514866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509620#discussion_r3074581209
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meshmc-unwrapped/package.nix b/pkgs/by-name/me/meshmc-unwrapped/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  dontWrapQtApps = true;
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Free, open source launcher for Minecraft";

> 

I thinks this not needed?
