From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbase91: init at 0.3.3
Date: Wed, 01 Apr 2026 15:40:42 +0000
Message-ID: <504524.rc3022935921@nixpkgs.nixlore.dev>
In-Reply-To: <504524.rc3022849323@nixpkgs.nixlore.dev>
References: <504524@nixpkgs.nixlore.dev> <504524.rc3022849323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504524#discussion_r3022935921
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbase91/package.nix b/pkgs/by-name/li/libbase91/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    llvm-ar crs libbase91.a base91.o
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/lib $out/include
> +    cp libbase91.so libbase91.a $out/lib/
> +    cp base91.h $out/include/
> +  '';

The upstream repo does not include man pages for the C library. PR description updated to remove the man page claim.
