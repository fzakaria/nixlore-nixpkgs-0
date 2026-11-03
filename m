From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.vacuum-map-parser-{dreame,ijai,roidmi,viomi}: init
Date: Tue, 03 Nov 2026 12:45:16 +0000
Message-ID: <576102.rc4454803623@nixpkgs.nixlore.dev>
In-Reply-To: <576102.patch.210be17c3955@nixpkgs.nixlore.dev>
References: <576102@nixpkgs.nixlore.dev> <576102.patch.210be17c3955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576102#discussion_r4454803623
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vacuum-map-parser-viomi/default.nix b/pkgs/development/python-modules/vacuum-map-parser-viomi/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    hash = "sha256-ritPucFznZvqgvCmp2RJ6SoGJko6LHL74ecSDhu7JG0=";
> +  };
> +
> +  postPatch = ''
> +    # Upstream doesn't set a version in the pyproject.toml file
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "0.0.0" "${finalAttrs.version}"
> +  '';

Please use the version set hook
