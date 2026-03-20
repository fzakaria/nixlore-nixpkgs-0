From: "Mx2uller" <Mx2uller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sview: 20_08 -> 26_02
Date: Fri, 20 Mar 2026 14:21:17 +0000
Message-ID: <490725.rc2966051469@nixpkgs.nixlore.dev>
In-Reply-To: <490725.rc2956519523@nixpkgs.nixlore.dev>
References: <490725@nixpkgs.nixlore.dev> <490725.rc2956519523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490725#discussion_r2966051469
X-GitHub-Login: Mx2uller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/sview/package.nix b/pkgs/by-name/sv/sview/package.nix
> @@ -33,17 +39,32 @@ stdenv.mkDerivation rec {
> [...]
>      libGL
> +    libx11
> +    libxext
>      libxpm
> +    libxrandr
>      openal
> +    openvr
> +    zenity

Thanks for explanation.
