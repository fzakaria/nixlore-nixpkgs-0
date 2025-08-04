From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angle: init at 7258
Date: Mon, 04 Aug 2025 10:24:38 +0000
Message-ID: <429389.rc2251063311@nixpkgs.nixlore.dev>
In-Reply-To: <429389.patch.e77bf38e5f9e@nixpkgs.nixlore.dev>
References: <429389@nixpkgs.nixlore.dev> <429389.patch.e77bf38e5f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429389#discussion_r2251063311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angle/package.nix b/pkgs/by-name/an/angle/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +      mkdir -p $out/lib/clang/${llvmMajorVersion}/lib/
> +      ln -s $out/resource-root/lib/linux \
> +        $out/lib/clang/${llvmMajorVersion}/lib/${triplet}
> +    '';
> +  };
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "angle";

That should be pname
