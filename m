From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imageglass: init at 10.0.5.825
Date: Fri, 28 Aug 2026 00:19:22 +0000
Message-ID: <556549.rc3876854901@nixpkgs.nixlore.dev>
In-Reply-To: <556549.patch.86f0f81d7526@nixpkgs.nixlore.dev>
References: <556549@nixpkgs.nixlore.dev> <556549.patch.86f0f81d7526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556549#discussion_r3876854901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imageglass/package.nix b/pkgs/by-name/im/imageglass/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  pname = "imageglass";
> +  version = "10.0.5.825";
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchurl {
> +    url = "https://github.com/d2phap/ImageGlass/releases/download/${finalAttrs.version}/ImageGlass_${finalAttrs.version}_linux-x64.tar.gz";

Why not build from source?
