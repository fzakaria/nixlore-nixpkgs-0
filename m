From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.kio-s3: init at 1.0.2
Date: Wed, 05 Aug 2026 18:35:16 +0000
Message-ID: <549621.rc3723081463@nixpkgs.nixlore.dev>
In-Reply-To: <549621.patch.16ed75137d40@nixpkgs.nixlore.dev>
References: <549621@nixpkgs.nixlore.dev> <549621.patch.16ed75137d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549621#discussion_r3723081463
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/misc/kio-s3/default.nix b/pkgs/kde/misc/kio-s3/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  extraNativeBuildInputs = [ pkg-config ];
> +  extraBuildInputs = [
> +    aws-sdk-cpp
> +    kcmutils
> +  ];
> +
> +  meta = {
> +    license = with lib.licenses; [

This should be possible to autogenerate with maintainers/scripts/kde/generate-licenses.
