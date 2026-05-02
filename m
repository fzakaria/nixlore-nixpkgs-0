From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracut: 059 -> 111
Date: Sat, 02 May 2026 17:10:44 +0000
Message-ID: <512485.rc3176952267@nixpkgs.nixlore.dev>
In-Reply-To: <512485.rc3176735164@nixpkgs.nixlore.dev>
References: <512485@nixpkgs.nixlore.dev> <512485.rc3176735164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512485#discussion_r3176952267
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dracut/package.nix b/pkgs/by-name/dr/dracut/package.nix
> @@ -29,13 +29,13 @@
> [...]
> +  version = "110";
>  
>    src = fetchFromGitHub {
> -    owner = "dracutdevs";
> -    repo = "dracut";
> +    owner = "dracut-ng";
> +    repo = "dracut-ng";
>      rev = finalAttrs.version;

done - thanks
