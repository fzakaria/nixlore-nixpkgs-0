From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: add ROCm support
Date: Sun, 26 Oct 2025 04:07:23 +0000
Message-ID: <454399.rc2463185843@nixpkgs.nixlore.dev>
In-Reply-To: <454399.rc2463168444@nixpkgs.nixlore.dev>
References: <454399@nixpkgs.nixlore.dev> <454399.rc2463168444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454399#discussion_r2463185843
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
> @@ -283,6 +283,11 @@ let
>      else
>        "cairo-gtk3${lib.optionalString waylandSupport "-wayland"}";
>  
> +  onnxruntime' = onnxruntime.override {
> +    # Disable ROCm GPU support for onnxruntime in firefox due to security concerns

I didn't want to push on this, but I think something actionable here would be great.

Shipping with more acceleration support would be quite nice.
