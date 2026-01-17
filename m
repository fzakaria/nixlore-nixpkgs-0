From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: move to `pkgs/by-name`
Date: Sat, 17 Jan 2026 20:28:23 +0000
Message-ID: <480855.rc2701496911@nixpkgs.nixlore.dev>
In-Reply-To: <480855.patch.5762bc6568c9@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev> <480855.patch.5762bc6568c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855#discussion_r2701496911
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7149,10 +7149,6 @@ with pkgs;
>      extraOnly = true;
>    };
>  
> -  libextractor = callPackage ../development/libraries/libextractor {
> -    libmpeg2 = mpeg2dec;

Shouldn't the package take `mped2dec` after this?
Never mind, I see it's an "alias".
