From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-kiosk: 0.42.0 -> 0.43.1
Date: Thu, 10 Sep 2026 22:17:39 +0000
Message-ID: <560195.rc3983986694@nixpkgs.nixlore.dev>
In-Reply-To: <560195.rc3941183879@nixpkgs.nixlore.dev>
References: <560195@nixpkgs.nixlore.dev> <560195.rc3941183879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560195#discussion_r3983986694
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-kiosk/package.nix b/pkgs/by-name/im/immich-kiosk/package.nix
> @@ -1,37 +1,37 @@
> [...]
>    };
>  
>    postPatch = ''
>      # Delete vendor directory to regenerate it consistently across platforms
>      rm -rf vendor
>      # immich-kiosk bumps go at a faster cadence than nixpkgs
> -    sed -i -E 's/^go 1\.26\.[0-9]+$/go 1.26/' go.mod
> +    sed -i -E 's/^go 1\.27\.[0-9]+$/go 1.27/' go.mod

Good idea!
