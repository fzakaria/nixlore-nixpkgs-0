From: "inomish" <inomish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vinz: init at 1.0.0
Date: Wed, 27 May 2026 15:24:54 +0000
Message-ID: <524447.rc3311858102@nixpkgs.nixlore.dev>
In-Reply-To: <524447.r4373611489@nixpkgs.nixlore.dev>
References: <524447@nixpkgs.nixlore.dev> <524447.r4373611489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524447#discussion_r3311858102
X-GitHub-Login: inomish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vinz/package.nix b/pkgs/by-name/vi/vinz/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp vinz $out/bin/vinz

You can simplify this with install
