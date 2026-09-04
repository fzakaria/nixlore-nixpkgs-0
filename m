From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.typegist: init at 0.0.0
Date: Fri, 04 Sep 2026 09:40:48 +0000
Message-ID: <559346.rc3932764285@nixpkgs.nixlore.dev>
In-Reply-To: <559346.patch.0fda9d56b18c@nixpkgs.nixlore.dev>
References: <559346@nixpkgs.nixlore.dev> <559346.patch.0fda9d56b18c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559346#discussion_r3932764285
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/typegist/default.nix b/pkgs/development/ocaml-modules/typegist/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  minimalOCamlVersion = "5.5.0";
> +
> +  src = fetchzip {
> +    url = "https://erratique.ch/software/typegist/releases/typegist-${version}.tbz";
> +    hash = "sha256-zt37VVZnlxvzw7idYw9v34rNiuJkWG37DqaqkzLDRXI=";
> +  };
> +
> +  buildPhase = "${topkg.run} build";

This is the default, isn’t it? Thus it can be removed.
