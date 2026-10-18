From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okular: add mobile version
Date: Sun, 18 Oct 2026 11:51:04 +0000
Message-ID: <575303.rc4306904705@nixpkgs.nixlore.dev>
In-Reply-To: <575303.rc4306653450@nixpkgs.nixlore.dev>
References: <575303@nixpkgs.nixlore.dev> <575303.rc4306653450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575303#discussion_r4306904705
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/okular/default.nix b/pkgs/kde/gear/okular/default.nix
> @@ -12,10 +12,20 @@
> [...]
>    fetchpatch,
>    discount,
> +  kirigami-addons,
>  }:
>  mkKdeDerivation {
>    pname = "okular";
>  
> +  outputs = [

Added it.
