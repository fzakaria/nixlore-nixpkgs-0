From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ezgzip: init at 0.2.3
Date: Mon, 29 Dec 2025 08:44:06 +0000
Message-ID: <474699.rc2650472234@nixpkgs.nixlore.dev>
In-Reply-To: <474699.patch.647c096395e1@nixpkgs.nixlore.dev>
References: <474699@nixpkgs.nixlore.dev> <474699.patch.647c096395e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474699#discussion_r2650472234
X-GitHub-Login: vbgl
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

Please download the proper release artifact from https://github.com/hcarty/ezgzip/releases/download/v0.2.3/ezgzip-v0.2.3.tbz
