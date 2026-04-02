From: "mart-w" <mart-w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ufbt: init at 0.2.6
Date: Thu, 02 Apr 2026 19:04:34 +0000
Message-ID: <504844.rc3029816153@nixpkgs.nixlore.dev>
In-Reply-To: <504844.rc3028021221@nixpkgs.nixlore.dev>
References: <504844@nixpkgs.nixlore.dev> <504844.rc3028021221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504844#discussion_r3029816153
X-GitHub-Login: mart-w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uf/ufbt/package.nix b/pkgs/by-name/uf/ufbt/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  libz,
> +
> +  extraRuntimeDependencies ? [ ],
> +}:
> +# Wrap ufbt in an FHS wrapper as it dynamically downloads and executes toolchains
> +let
> +  version = "0.2.6";
> +  ufbt-unwrapped = callPackage ./ufbt-unwrapped.nix { inherit version; };

Sounds like a good idea, will do that
