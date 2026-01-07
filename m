From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rocmPackages: 6.4.3 -> 7.0.2
Date: Wed, 07 Jan 2026 18:53:00 +0000
Message-ID: <469378.rc2669708622@nixpkgs.nixlore.dev>
In-Reply-To: <469378.patch.b280ad4aafe5@nixpkgs.nixlore.dev>
References: <469378@nixpkgs.nixlore.dev> <469378.patch.b280ad4aafe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469378#discussion_r2669708622
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/rocm-smi/default.nix b/pkgs/development/rocm-modules/rocm-smi/default.nix
> @@ -11,17 +11,17 @@
> [...]
>      rev = "rocm-${finalAttrs.version}";
> -    hash = "sha256-yJ3Bf+tM39JWbY+A0NlpHNkvythdAdz6ZVp1AvLcXhk=";
> +    hash = "sha256-LzWKWiHmMDGO2ejvcT0BBg22HbYD9q0fxK/bq6JvcnQ=";
>    };
>  
>    patches = [
> -    ./cmake.patch
> +    # ./cmake.patch

If it’s not needed anymore, shall we remove the patch?
