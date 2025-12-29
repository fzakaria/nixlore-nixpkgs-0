From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ezgzip: init at 0.2.3
Date: Mon, 29 Dec 2025 16:44:32 +0000
Message-ID: <474699.rc2651359303@nixpkgs.nixlore.dev>
In-Reply-To: <474699.rc2650472234@nixpkgs.nixlore.dev>
References: <474699@nixpkgs.nixlore.dev> <474699.rc2650472234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474699#discussion_r2651359303
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ezgzip/default.nix b/pkgs/development/ocaml-modules/ezgzip/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  minimalOCamlVersion = "4.03.0";
> +  src = fetchFromGitHub {
> +    owner = "hcarty";
> +    repo = "ezgzip";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-OQ4JT1pYkeJbi8iMGpcFp8j0DawZCguFfWQmJCwgUXQ=";
> +  };
> +  propagatedBuildInputs = [

Thanks! Fixed.
