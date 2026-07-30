From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] colibri2: init at 0.6
Date: Thu, 30 Jul 2026 08:33:21 +0000
Message-ID: <535648.rc3681218402@nixpkgs.nixlore.dev>
In-Reply-To: <535648.patch.a58682adecdc@nixpkgs.nixlore.dev>
References: <535648@nixpkgs.nixlore.dev> <535648.patch.a58682adecdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535648#discussion_r3681218402
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/flint/default.nix b/pkgs/development/ocaml-modules/flint/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    repo = "ocaml-flint";
> +    tag = finalAttrs.version;
> +    hash = "sha256-VEAyLKXH7SNnoSML4uFV2b4vI93+Tar7ZhBW1oqFQCM=";
> +  };
> +
> +  dontConfigure = true; # ./configure directory
> +
> +  strictDeps = true;

The `strictDeps` attribute is already set by `buildDunePackage` and can be removed.
