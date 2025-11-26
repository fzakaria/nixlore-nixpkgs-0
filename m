From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] fladder: init at 0.8.0
Date: Wed, 26 Nov 2025 08:53:42 +0000
Message-ID: <465019.rc2564047207@nixpkgs.nixlore.dev>
In-Reply-To: <465019.patch.a21327ee6c06@nixpkgs.nixlore.dev>
References: <465019@nixpkgs.nixlore.dev> <465019.patch.a21327ee6c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465019#discussion_r2564047207
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
> @@ -0,0 +1,244 @@
> [...]
> +
> +  # mimalloc required by media_kit_libs_linux
> +  mimalloc = fetchurl {
> +    url = "https://github.com/microsoft/mimalloc/archive/refs/tags/v2.1.2.tar.gz";
> +    hash = "sha256-Kxv/b3F/lyXHC/jXnkeG2hPeiicAWeS6C90mKue+Rus=";
> +  };
> +
> +  runtimeDependencies = [

Are these all needed? For example, I guess `libGL` should be provided together with flutter.
