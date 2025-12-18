From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gobject-introspection: improve support for structuredAttrs
Date: Thu, 18 Dec 2025 19:31:23 +0000
Message-ID: <471930.rc2632387251@nixpkgs.nixlore.dev>
In-Reply-To: <471930.patch.b5406a66996e@nixpkgs.nixlore.dev>
References: <471930@nixpkgs.nixlore.dev> <471930.patch.b5406a66996e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471930#discussion_r2632387251
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/setup-hook.sh b/pkgs/development/libraries/gobject-introspection/setup-hook.sh
> @@ -10,7 +10,17 @@ make_gobject_introspection_find_gir_files() {
>      fi
>  }
>  
> +export_gobject_introspection_fallback_path() {
> +    # Newer multiple-output-optimized stdenv has an environment variable

In the context of structured attrs "environment variable" is not correct, because it's precisely not an environment variable, but just a bash variable.
