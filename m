From: "TotalyEnglizLitrate" <TotalyEnglizLitrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dell-bios-fan-control: init package at 0-unstable-2022-01-19 and init module
Date: Sun, 30 Nov 2025 13:13:00 +0000
Message-ID: <466474.rc2573648714@nixpkgs.nixlore.dev>
In-Reply-To: <466474.patch.a61f914f8c9b@nixpkgs.nixlore.dev>
References: <466474@nixpkgs.nixlore.dev> <466474.patch.a61f914f8c9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466474#discussion_r2573648714
X-GitHub-Login: TotalyEnglizLitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dell-bios-fan-control/package.nix b/pkgs/by-name/de/dell-bios-fan-control/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp dell-bios-fan-control $out/bin
> +  '';
> +
> +  meta = {
> +    description = "A user space utility to set control of fans by bios on some Dell Laptops";

It does not support just the 9560, it supports a good chunk of the older lattitude/xps lineup (afaik, maybe other ones too), which is why I left it out, but this is a good point, I'll change it to `some older Dell laptops` instead.
