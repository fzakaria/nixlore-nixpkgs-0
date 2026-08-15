From: "yaaaarn" <yaaaarn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiktok-sans: init at 4.000
Date: Sat, 15 Aug 2026 15:22:40 +0000
Message-ID: <552841.rc3789639514@nixpkgs.nixlore.dev>
In-Reply-To: <552841.rc3788406957@nixpkgs.nixlore.dev>
References: <552841@nixpkgs.nixlore.dev> <552841.rc3788406957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552841#discussion_r3789639514
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiktok-sans/package.nix b/pkgs/by-name/ti/tiktok-sans/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "tiktok-sans";
> +  version = "4.000";
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchzip {
> +    url = "https://github.com/tiktok/TikTokSans/releases/download/v${finalAttrs.version}/TikTokSans-v${finalAttrs.version}.zip";

I suppose so
