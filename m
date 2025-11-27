From: "masrlinu" <masrlinu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptomator-cli: init at 0.6.2
Date: Thu, 27 Nov 2025 13:48:29 +0000
Message-ID: <462118.rc2568778571@nixpkgs.nixlore.dev>
In-Reply-To: <462118.rc2568457223@nixpkgs.nixlore.dev>
References: <462118@nixpkgs.nixlore.dev> <462118.rc2568457223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462118#discussion_r2568778571
X-GitHub-Login: masrlinu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptomator-cli/package.nix b/pkgs/by-name/cr/cryptomator-cli/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +      else if stdenv.hostPlatform.isAarch64 then
> +        "org.cryptomator.jfuse.linux.aarch64"
> +      else
> +        "no.native.access.available"
> +    }
> +
> +    # Create wrapper script
> +    makeShellWrapper ${jdk}/bin/java $out/bin/${pname} \

ok, I replaced ${pname} with cryptomator-cli and in cryptomator I replaced it with cryptomator.
