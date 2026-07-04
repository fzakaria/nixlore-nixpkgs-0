From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roblox: init at 0.717.0.7170982
Date: Sat, 04 Jul 2026 18:33:56 +0000
Message-ID: <491420.rc3523675539@nixpkgs.nixlore.dev>
In-Reply-To: <491420.rc3523581489@nixpkgs.nixlore.dev>
References: <491420@nixpkgs.nixlore.dev> <491420.rc3523581489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491420#discussion_r3523675539
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roblox/package.nix b/pkgs/by-name/ro/roblox/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchzip {
> +    url = "https://web.archive.org/web/20260604191635/http://setup.rbxcdn.com/mac/arm64/version-b6bc8a3f6c184e6f-RobloxPlayer.zip";
> +    stripRoot = false;
> +    hash = "sha256-l2p7zSjV8bZvetQyVVjRdy693hVk7SrBHxeGgIv1GdE=";
> +  };

I did it because the url hashes kept changing every couple of days.
