From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests: fix some tests
Date: Mon, 04 Aug 2025 16:12:15 +0000
Message-ID: <430864.rc2251954670@nixpkgs.nixlore.dev>
In-Reply-To: <430864.patch.e6821ba6f274@nixpkgs.nixlore.dev>
References: <430864@nixpkgs.nixlore.dev> <430864.patch.e6821ba6f274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430864#discussion_r2251954670
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/auto-patchelf-hook/package.nix b/pkgs/test/auto-patchelf-hook/package.nix
> @@ -100,4 +100,7 @@ stdenv.mkDerivation {
>  
>    doInstallCheck = true;
>    inherit __structuredAttrs;
> +  meta = {
> +    platforms = [ "x86_64-linux" ];
> +  };

Should we limit these to all `linux` in general, not just x86_64?
