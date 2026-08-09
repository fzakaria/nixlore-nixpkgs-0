From: "RealDaroche" <RealDaroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.kio-s3: init at 1.0.2
Date: Sun, 09 Aug 2026 07:05:46 +0000
Message-ID: <549621.rc3742975928@nixpkgs.nixlore.dev>
In-Reply-To: <549621.rc3741747123@nixpkgs.nixlore.dev>
References: <549621@nixpkgs.nixlore.dev> <549621.rc3741747123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549621#discussion_r3742975928
X-GitHub-Login: RealDaroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/misc/kio-s3/default.nix b/pkgs/kde/misc/kio-s3/default.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  mkKdeDerivation,
> +  fetchurl,
> +  pkg-config,
> +  aws-sdk-cpp,
> +  aws-sdk-cpp-s3 ? aws-sdk-cpp.override { apis = [ "s3" ]; },

Changed for a let binding as requested
