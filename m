From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgConfigCheckHook: init
Date: Wed, 14 Oct 2026 12:06:16 +0000
Message-ID: <573917.rc4270512589@nixpkgs.nixlore.dev>
In-Reply-To: <573917.patch.efbb5cc99ed0@nixpkgs.nixlore.dev>
References: <573917@nixpkgs.nixlore.dev> <573917.patch.efbb5cc99ed0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573917#discussion_r4270512589
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkgConfigCheckHook/package.nix b/pkgs/by-name/pk/pkgConfigCheckHook/package.nix
> @@ -0,0 +1,15 @@
> [...]
> +
> +makeSetupHook {
> +  name = "pkg-config-check-hook";
> +
> +  propagatedNativeBuildInputs = [ pkg-config ];
> +
> +  substitutions = {
> +    pkgconfig = lib.getExe pkg-config;

should this come from buildPackages?
