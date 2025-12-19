From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gobject-introspection: improve support for structuredAttrs
Date: Fri, 19 Dec 2025 01:13:36 +0000
Message-ID: <471930.rc2633214827@nixpkgs.nixlore.dev>
In-Reply-To: <471930.rc2632387251@nixpkgs.nixlore.dev>
References: <471930@nixpkgs.nixlore.dev> <471930.rc2632387251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471930#discussion_r2633214827
X-GitHub-Login: SFrijters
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

That's what I get for copying the old comment :) Tweaked it.
