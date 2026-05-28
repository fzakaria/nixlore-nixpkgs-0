From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ta-lib: 0.4.0 -> 0.6.4, python3Packages.ta-lib: init at 0.6.8
Date: Thu, 28 May 2026 08:56:09 +0000
Message-ID: <488412.rc3316539096@nixpkgs.nixlore.dev>
In-Reply-To: <488412.patch.fe0ec4e48b02@nixpkgs.nixlore.dev>
References: <488412@nixpkgs.nixlore.dev> <488412.patch.fe0ec4e48b02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488412#discussion_r3316539096
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/ta-lib/package.nix b/pkgs/by-name/ta/ta-lib/package.nix
> @@ -2,33 +2,42 @@
> [...]
> +  configureFlags = [
> +    "--libdir=${placeholder "out"}/lib"
> +  ];
>  
> -    platforms = lib.platforms.linux;
> -    maintainers = with lib.maintainers; [ rafael ];
> +  meta = with lib; {
> +    description = "A widely used library for technical analysis of financial market data";

Description should not start with "A ". See https://nixos.org/manual/nixpkgs/unstable/#var-meta-description.
