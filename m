From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arandr: make xrandr a propagated build input
Date: Sun, 19 Jul 2026 12:32:44 +0000
Message-ID: <476233.rc3610553579@nixpkgs.nixlore.dev>
In-Reply-To: <476233.rc3548606514@nixpkgs.nixlore.dev>
References: <476233@nixpkgs.nixlore.dev> <476233.rc3548606514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476233#discussion_r3610553579
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arandr/package.nix b/pkgs/by-name/ar/arandr/package.nix
> @@ -39,10 +39,13 @@ buildPythonApplication rec {
>      wrapGAppsHook3
>    ];
>  
> +  propagatedBuildInputs = [
> +    xrandr

patching was awkward so I went with `makeWrapperArgs` https://github.com/NixOS/nixpkgs/pull/543498
