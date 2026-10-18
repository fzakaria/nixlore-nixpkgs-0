From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okular: add mobile version
Date: Sun, 18 Oct 2026 10:25:49 +0000
Message-ID: <575303.rc4306664076@nixpkgs.nixlore.dev>
In-Reply-To: <575303.rc4306653450@nixpkgs.nixlore.dev>
References: <575303@nixpkgs.nixlore.dev> <575303.rc4306653450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575303#discussion_r4306664076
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

It was done similarly here: https://github.com/NixOS/nixpkgs/blob/e0b46fefdea0b666445e3d9a481c307d7be32e0f/pkgs/kde/plasma/plasma-workspace/default.nix#L48 so it might be useful :)
