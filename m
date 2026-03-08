From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sing-box: support naive outbound
Date: Sun, 08 Mar 2026 12:33:18 +0000
Message-ID: <495515.rc2901771015@nixpkgs.nixlore.dev>
In-Reply-To: <495515.rc2871624293@nixpkgs.nixlore.dev>
References: <495515@nixpkgs.nixlore.dev> <495515.rc2871624293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495515#discussion_r2901771015
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cronet-go/package.nix b/pkgs/by-name/cr/cronet-go/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    name = "llvmCcAndBintools";
> +    paths = [
> +      buildPackages.rustc.llvmPackages.llvm
> +      buildPackages.rustc.llvmPackages.stdenv.cc
> +    ];
> +  };
> +in
> +stdenvNoCC.mkDerivation (finalAttrs: {

Upstream has taken over maintenance of naiveproxy in https://github.com/SagerNet/naiveproxy and updated Chromium to 145.0.7632.159 in https://github.com/SagerNet/naiveproxy/commit/3bee320812e2f1d31d41f6c5c471cd27ac53346d.  The version is fairly recent, and should be enough to show that they have the ability to keep the version up to date.
